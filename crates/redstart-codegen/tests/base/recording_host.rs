// Synthetic event and contract reads. Only timestamp arithmetic uses machine integers.
#[derive(Default)]
struct Recorder(Vec<(String, String)>);

impl Host for Recorder {
    type Value = String;
    type Error = &'static str;

    fn event(&self, path: &str) -> Result<String, Self::Error> {
        Ok(match path {
            "block.timestamp" => "90001",
            "params.id" => "0xabc",
            "params.sqrtPriceX96" => "79228162514264337593543950336",
            "params.tick" => "-17",
            other => other,
        }
        .into())
    }

    fn literal(&self, _: &str, text: &str) -> Result<String, Self::Error> {
        Ok(text.into())
    }

    fn convert(&self, _: &str, value: String) -> Result<String, Self::Error> {
        Ok(value)
    }

    fn binary(&self, op: &str, left: String, right: String) -> Result<String, Self::Error> {
        if op == "+" {
            return Ok(left + &right);
        }
        let a = left.parse::<i32>().unwrap();
        let b = right.parse::<i32>().unwrap();
        Ok(match op {
            "/" => a / b,
            "*" => a * b,
            _ => return Err("unsupported operator"),
        }
        .to_string())
    }

    fn call(
        &self,
        abi: &str,
        address: String,
        method: &str,
    ) -> Result<Option<String>, Self::Error> {
        assert_eq!(abi, "ERC20");
        Ok((address == "params.currency0").then(|| method.into()))
    }

    fn create(
        &mut self,
        entity: &str,
        id: String,
        fields: &[(&str, String)],
    ) -> Result<(), Self::Error> {
        let field = |key| fields.iter().find(|(k, _)| *k == key).unwrap().1.as_str();
        match entity {
            "Token" => assert_eq!(
                field("symbol"),
                if id == "params.currency0" {
                    "symbol"
                } else {
                    "unknown"
                }
            ),
            "Pool" => {
                assert_eq!(field("sqrtPrice"), "79228162514264337593543950336");
                assert_eq!(field("tick"), "-17");
            }
            "PoolDayData" => assert_eq!(field("date"), "86400"),
            "PoolHourData" => assert_eq!(field("periodStartUnix"), "90000"),
            _ => {}
        }
        self.0.push((entity.into(), id));
        Ok(())
    }
}

fn main() {
    let mut host = Recorder::default();
    handle_Manager_Initialize(&mut host).unwrap();
    let writes: Vec<_> = host
        .0
        .iter()
        .map(|(e, id)| (e.as_str(), id.as_str()))
        .collect();
    assert_eq!(
        writes,
        [
            ("Bundle", "1"),
            ("PoolManager", "address"),
            ("Token", "params.currency0"),
            ("Token", "params.currency1"),
            ("Pool", "0xabc"),
            ("PoolDayData", "0xabc-1"),
            ("PoolHourData", "0xabc-25")
        ]
    );
}
