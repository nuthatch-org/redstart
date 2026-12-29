// Create-only fixture for the first pool. No existing entities.
abi PoolManager from "./abis/PoolManager.json"
abi ERC20 from "./abis/ERC20.json"

source Manager {
  abi: PoolManager
  network: base
  address: 0x498581fF718922c3f8e6A244956aF099B2652b2b
  startBlock: 25350988
}

entity Bundle {
  id: Id<String>
  ethPriceUSD: BigDecimal
}

entity PoolManager {
  id: Id<String>
  poolCount: BigInt
  txCount: BigInt
  totalVolumeUSD: BigDecimal
  totalVolumeETH: BigDecimal
  totalFeesUSD: BigDecimal
  totalFeesETH: BigDecimal
  untrackedVolumeUSD: BigDecimal
  totalValueLockedUSD: BigDecimal
  totalValueLockedETH: BigDecimal
  totalValueLockedUSDUntracked: BigDecimal
  totalValueLockedETHUntracked: BigDecimal
  owner: String
}

entity Token {
  id: Id<String>
  symbol: String
  name: String
  decimals: BigInt
  totalSupply: BigInt
  volume: BigDecimal
  volumeUSD: BigDecimal
  untrackedVolumeUSD: BigDecimal
  feesUSD: BigDecimal
  txCount: BigInt
  poolCount: BigInt
  totalValueLocked: BigDecimal
  totalValueLockedUSD: BigDecimal
  totalValueLockedUSDUntracked: BigDecimal
  derivedETH: BigDecimal
  whitelistPools: [Pool]
}

entity Pool {
  id: Id<String>
  createdAtTimestamp: BigInt
  createdAtBlockNumber: BigInt
  token0: Token
  token1: Token
  feeTier: BigInt
  liquidity: BigInt
  sqrtPrice: BigInt
  token0Price: BigDecimal
  token1Price: BigDecimal
  tick: BigInt
  tickSpacing: BigInt
  observationIndex: BigInt
  volumeToken0: BigDecimal
  volumeToken1: BigDecimal
  volumeUSD: BigDecimal
  untrackedVolumeUSD: BigDecimal
  feesUSD: BigDecimal
  txCount: BigInt
  collectedFeesToken0: BigDecimal
  collectedFeesToken1: BigDecimal
  collectedFeesUSD: BigDecimal
  totalValueLockedToken0: BigDecimal
  totalValueLockedToken1: BigDecimal
  totalValueLockedETH: BigDecimal
  totalValueLockedUSD: BigDecimal
  totalValueLockedUSDUntracked: BigDecimal
  liquidityProviderCount: BigInt
  hooks: String
}

entity PoolDayData {
  id: Id<String>
  date: Int
  pool: Pool
  liquidity: BigInt
  sqrtPrice: BigInt
  token0Price: BigDecimal
  token1Price: BigDecimal
  tick: BigInt
  tvlUSD: BigDecimal
  volumeToken0: BigDecimal
  volumeToken1: BigDecimal
  volumeUSD: BigDecimal
  feesUSD: BigDecimal
  txCount: BigInt
  open: BigDecimal
  high: BigDecimal
  low: BigDecimal
  close: BigDecimal
}

entity PoolHourData {
  id: Id<String>
  periodStartUnix: Int
  pool: Pool
  liquidity: BigInt
  sqrtPrice: BigInt
  token0Price: BigDecimal
  token1Price: BigDecimal
  tick: BigInt
  tvlUSD: BigDecimal
  volumeToken0: BigDecimal
  volumeToken1: BigDecimal
  volumeUSD: BigDecimal
  feesUSD: BigDecimal
  txCount: BigInt
  open: BigDecimal
  high: BigDecimal
  low: BigDecimal
  close: BigDecimal
}

handler on Manager.Initialize(event) {
  let poolId = event.params.id.toHexString()
  let token0 = event.params.currency0.toHexString()
  let token1 = event.params.currency1.toHexString()
  let timestamp = event.block.timestamp.toI32()
  let day = timestamp / 86400
  let hour = timestamp / 3600
  Bundle.create("1", {
    ethPriceUSD: BigDecimal.zero,
  })
  PoolManager.create(event.address.toHexString(), {
    poolCount: BigInt.fromI32(1),
    txCount: BigInt.zero,
    totalVolumeUSD: BigDecimal.zero,
    totalVolumeETH: BigDecimal.zero,
    totalFeesUSD: BigDecimal.zero,
    totalFeesETH: BigDecimal.zero,
    untrackedVolumeUSD: BigDecimal.zero,
    totalValueLockedUSD: BigDecimal.zero,
    totalValueLockedETH: BigDecimal.zero,
    totalValueLockedUSDUntracked: BigDecimal.zero,
    totalValueLockedETHUntracked: BigDecimal.zero,
    owner: "0x0000000000000000000000000000000000000000",
  })
  let symbol0 = match ERC20.bind(event.params.currency0).symbol() {
    Ok(value) => { value }
    Err(err) => { "unknown" }
  }
  let name0 = match ERC20.bind(event.params.currency0).name() {
    Ok(value) => { value }
    Err(err) => { "unknown" }
  }
  let totalSupply0 = match ERC20.bind(event.params.currency0).totalSupply() {
    Ok(value) => { value }
    Err(err) => { BigInt.zero }
  }
  let decimals0 = match ERC20.bind(event.params.currency0).decimals() {
    Ok(value) => { value }
    Err(err) => { BigInt.zero }
  }
  Token.create(token0, {
    symbol: symbol0,
    name: name0,
    decimals: decimals0,
    totalSupply: totalSupply0,
    volume: BigDecimal.zero,
    volumeUSD: BigDecimal.zero,
    untrackedVolumeUSD: BigDecimal.zero,
    feesUSD: BigDecimal.zero,
    txCount: BigInt.zero,
    poolCount: BigInt.zero,
    totalValueLocked: BigDecimal.zero,
    totalValueLockedUSD: BigDecimal.zero,
    totalValueLockedUSDUntracked: BigDecimal.zero,
    derivedETH: BigDecimal.zero,
    whitelistPools: [],
  })
  let symbol1 = match ERC20.bind(event.params.currency1).symbol() {
    Ok(value) => { value }
    Err(err) => { "unknown" }
  }
  let name1 = match ERC20.bind(event.params.currency1).name() {
    Ok(value) => { value }
    Err(err) => { "unknown" }
  }
  let totalSupply1 = match ERC20.bind(event.params.currency1).totalSupply() {
    Ok(value) => { value }
    Err(err) => { BigInt.zero }
  }
  let decimals1 = match ERC20.bind(event.params.currency1).decimals() {
    Ok(value) => { value }
    Err(err) => { BigInt.zero }
  }
  Token.create(token1, {
    symbol: symbol1,
    name: name1,
    decimals: decimals1,
    totalSupply: totalSupply1,
    volume: BigDecimal.zero,
    volumeUSD: BigDecimal.zero,
    untrackedVolumeUSD: BigDecimal.zero,
    feesUSD: BigDecimal.zero,
    txCount: BigInt.zero,
    poolCount: BigInt.zero,
    totalValueLocked: BigDecimal.zero,
    totalValueLockedUSD: BigDecimal.zero,
    totalValueLockedUSDUntracked: BigDecimal.zero,
    derivedETH: BigDecimal.zero,
    whitelistPools: [],
  })
  Pool.create(poolId, {
    createdAtTimestamp: event.block.timestamp,
    createdAtBlockNumber: event.block.number,
    token0: token0,
    token1: token1,
    feeTier: BigInt.fromI32(event.params.fee),
    liquidity: BigInt.zero,
    sqrtPrice: event.params.sqrtPriceX96,
    token0Price: BigDecimal.zero,
    token1Price: BigDecimal.zero,
    tick: BigInt.fromI32(event.params.tick),
    tickSpacing: BigInt.fromI32(event.params.tickSpacing),
    observationIndex: BigInt.zero,
    volumeToken0: BigDecimal.zero,
    volumeToken1: BigDecimal.zero,
    volumeUSD: BigDecimal.zero,
    untrackedVolumeUSD: BigDecimal.zero,
    feesUSD: BigDecimal.zero,
    txCount: BigInt.zero,
    collectedFeesToken0: BigDecimal.zero,
    collectedFeesToken1: BigDecimal.zero,
    collectedFeesUSD: BigDecimal.zero,
    totalValueLockedToken0: BigDecimal.zero,
    totalValueLockedToken1: BigDecimal.zero,
    totalValueLockedETH: BigDecimal.zero,
    totalValueLockedUSD: BigDecimal.zero,
    totalValueLockedUSDUntracked: BigDecimal.zero,
    liquidityProviderCount: BigInt.zero,
    hooks: event.params.hooks.toHexString(),
  })
  PoolDayData.create(poolId + "-" + day.toString(), {
    date: day * 86400,
    pool: poolId,
    liquidity: BigInt.zero,
    sqrtPrice: event.params.sqrtPriceX96,
    token0Price: BigDecimal.zero,
    token1Price: BigDecimal.zero,
    tick: BigInt.fromI32(event.params.tick),
    tvlUSD: BigDecimal.zero,
    volumeToken0: BigDecimal.zero,
    volumeToken1: BigDecimal.zero,
    volumeUSD: BigDecimal.zero,
    feesUSD: BigDecimal.zero,
    txCount: BigInt.zero,
    open: BigDecimal.zero,
    high: BigDecimal.zero,
    low: BigDecimal.zero,
    close: BigDecimal.zero,
  })
  PoolHourData.create(poolId + "-" + hour.toString(), {
    periodStartUnix: hour * 3600,
    pool: poolId,
    liquidity: BigInt.zero,
    sqrtPrice: event.params.sqrtPriceX96,
    token0Price: BigDecimal.zero,
    token1Price: BigDecimal.zero,
    tick: BigInt.fromI32(event.params.tick),
    tvlUSD: BigDecimal.zero,
    volumeToken0: BigDecimal.zero,
    volumeToken1: BigDecimal.zero,
    volumeUSD: BigDecimal.zero,
    feesUSD: BigDecimal.zero,
    txCount: BigInt.zero,
    open: BigDecimal.zero,
    high: BigDecimal.zero,
    low: BigDecimal.zero,
    close: BigDecimal.zero,
  })
}
