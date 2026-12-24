[![conventional commits](https://img.shields.io/badge/conventional%20commits-1.0.0-yellow.svg)](https://conventionalcommits.org) [![semantic versioning](https://img.shields.io/badge/semantic%20versioning-2.0.0-green.svg)](https://semver.org)

## [1.26.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.25.4...v1.26.0) (2026-12-24)

### 🍕 Features

* refactored brp-pb-client-soap logic to first filter based on address and then create/get persoonssleutel per BSN ([#462](https://github.com/wearefrank/haalcentraal-connector/issues/462)) ([ba7e80d](https://github.com/wearefrank/haalcentraal-connector/commit/ba7e80d6d5469733cdc40319c1145238287653da))

## [1.25.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.25.3...v1.25.4) (2026-12-24)

### 🐛 Bug Fixes

* enhance address filtering logic for empty huisletter and huisnummertoevoeging ([#461](https://github.com/wearefrank/haalcentraal-connector/issues/461)) ([a4537aa](https://github.com/wearefrank/haalcentraal-connector/commit/a4537aaa3b7a2c780514b6e63a97a4c2052c50f5))

## [1.25.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.25.2...v1.25.3) (2026-12-23)

### 🐛 Bug Fixes

* update huisletter handling to only use adresregel1 when verblijfadres is absent ([#459](https://github.com/wearefrank/haalcentraal-connector/issues/459)) ([bcc1930](https://github.com/wearefrank/haalcentraal-connector/commit/bcc1930682f6cafac376c28125e5c505f3ee21a8))

## [1.25.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.25.1...v1.25.2) (2026-12-07)

### 🐛 Bug Fixes

* avoid resynchronizing people with active subscribers ([35a01e9](https://github.com/wearefrank/haalcentraal-connector/commit/35a01e9c68fd09ca227cafaf9fdbb3cf03d7058e)), closes [#446](https://github.com/wearefrank/haalcentraal-connector/issues/446)
* reconcile bulk-import subscriptions per application ([5a2eb97](https://github.com/wearefrank/haalcentraal-connector/commit/5a2eb97f35697024e4f72ad0e6d4dd9a023867a1)), closes [#445](https://github.com/wearefrank/haalcentraal-connector/issues/445)
* use 24-hour times in outgoing StUF messages ([cbffb0b](https://github.com/wearefrank/haalcentraal-connector/commit/cbffb0bb54a3ca4d24e67c5e6b8d819ba9cca433)), closes [#448](https://github.com/wearefrank/haalcentraal-connector/issues/448)

### ✅ Tests

* cover bulk import task processing ([5c82fb3](https://github.com/wearefrank/haalcentraal-connector/commit/5c82fb37a3b3893ee28b3557f695d430bd4b3762)), closes [#446](https://github.com/wearefrank/haalcentraal-connector/issues/446)

## [1.25.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.25.0...v1.25.1) (2026-11-16)

### 🤖 Build System

* **dependencies:** bump f!f version to 10.2.2-20261107.034832 ([7714a1b](https://github.com/wearefrank/haalcentraal-connector/commit/7714a1b5e333e8354de921a3affb9f02467caf84))

## [1.25.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.25...v1.25.0) (2026-11-16)

### 🍕 Features

* callbacksender - implemented partner lookup to check if they're deceased (only when needed and allowed) ([96bbc09](https://github.com/wearefrank/haalcentraal-connector/commit/96bbc09d1df62d745a8ddbcb8cb5352dca477d0e))
* implemented partner lookup to check if they're deceased (only when needed and allowed) ([d669a68](https://github.com/wearefrank/haalcentraal-connector/commit/d669a6865647d2e89a4ecc6b2fc033e1c042d562))

### 🐛 Bug Fixes

* correctly get (up to 20) partners bsn to get determine the redenOntbindings field ([bd8156b](https://github.com/wearefrank/haalcentraal-connector/commit/bd8156b5d60b6caf8bd080c9945e702e398e1838))
* partial dates now returns WaardeOnbekend ([dfd2082](https://github.com/wearefrank/haalcentraal-connector/commit/dfd2082a67b337a9ebb38984bacc088ede7403bc))
* sync callback authorizedApplicationsMap with SOAP and request partner BSN for DEC_ZKN ([045595e](https://github.com/wearefrank/haalcentraal-connector/commit/045595e75f5f2eac3a718eb4d73711d60b1d9881))

### 📝 Documentation

* document 20 dissolved partner limit for redenOntbinding lookup ([1bc1190](https://github.com/wearefrank/haalcentraal-connector/commit/1bc1190fcda0d1bcb4bbea219fb517a4d5e73a6c))

### 🧑‍💻 Code Refactoring

* updated pipe name and refactored xslt logic so it is more readable ([1dad9a9](https://github.com/wearefrank/haalcentraal-connector/commit/1dad9a99c35a376aba7b77fe6decb43e2ff966a5))

### ✅ Tests

* added tests to validate callback flow ([9e08548](https://github.com/wearefrank/haalcentraal-connector/commit/9e08548fecb79b43369dff04c6eeca186d924422))
* added tests to validate raadpleegMetBSN flow ([389c039](https://github.com/wearefrank/haalcentraal-connector/commit/389c039bb56628d9b444e40334e9ff56d2b128cb))
* added the extra stub steps to get the partner information for the callbacks tests ([fe0dbb3](https://github.com/wearefrank/haalcentraal-connector/commit/fe0dbb35dfc67af4e4d321f4a7f12425d5dcde59))
* trim fixtures of new scenarios and add partial-date and lookup-error scenarios ([7b7a3b8](https://github.com/wearefrank/haalcentraal-connector/commit/7b7a3b8646ab90f12320d5a6c4e9dd8fa3ebdd1d))
* updated existing tests ([558c5fe](https://github.com/wearefrank/haalcentraal-connector/commit/558c5fe71a133d810b629ae3dc2d99065240873f))
* verify callback redenOntbinding per relation when an earlier partner died and a later one divorced ([c73cc31](https://github.com/wearefrank/haalcentraal-connector/commit/c73cc313b7bae32b5b209f7440e3916aa2a08b2a))
* verify SOAP redenOntbinding per relation when an earlier partner died and a later one divorced ([fe858ac](https://github.com/wearefrank/haalcentraal-connector/commit/fe858acf6031a039d7979a7a50b307ba630e45aa))

## [1.24.25](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.24...v1.24.25) (2026-11-16)

### 🐛 Bug Fixes

* the BG:inp.gemeenteVanInschrijving value will only be used from the main object ([5975652](https://github.com/wearefrank/haalcentraal-connector/commit/59756520a2bc7ddb3a2ac80442646050f88757e5))
* updated mappingStufToJson.xslt to remove unneeded fields and use gor.straatnaam, aoa.huisnummer and inp.gemeenteVanInschrijving when available ([19ad24b](https://github.com/wearefrank/haalcentraal-connector/commit/19ad24bfbc4fcbf2a7f8241380edf00e7f850d6d))

### ✅ Tests

* cover gemeente fallback for naam and straat searches without woonplaatsNaam ([7d01c6d](https://github.com/wearefrank/haalcentraal-connector/commit/7d01c6dfd8adf3572fec411f18191b9e17d6c95e)), closes [#424](https://github.com/wearefrank/haalcentraal-connector/issues/424)

### 🤖 Build System

* **dependencies:** bump the github-actions group across 1 directory with 10 updates ([7ad4a63](https://github.com/wearefrank/haalcentraal-connector/commit/7ad4a63d78c3b0afb01d98f5a51adca335f33d13))
* **dependencies:** bump the github-actions group with 7 updates ([5a710d9](https://github.com/wearefrank/haalcentraal-connector/commit/5a710d9b19261a3ad53b5c18a399ce906b6ff0de))

## [1.24.24](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.23...v1.24.24) (2026-11-10)

### 🐛 Bug Fixes

* translate StUF:exact="false" on name and street fields to haalcentraal wildcard ([#431](https://github.com/wearefrank/haalcentraal-connector/issues/431)) ([a7279b7](https://github.com/wearefrank/haalcentraal-connector/commit/a7279b77db9d1689cfb376ef4b3df751e88039bd))

## [1.24.23](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.22...v1.24.23) (2026-10-30)

### 🐛 Bug Fixes

* fixed burgelijke staat mapping in callback translation ([429ff38](https://github.com/wearefrank/haalcentraal-connector/commit/429ff38168a23331d9ecf0d5ff5fe0371b95f014))
* prevent the SOAP translation from failing for a person with multiple partners ([c46ac28](https://github.com/wearefrank/haalcentraal-connector/commit/c46ac280728dc8557f69f705e25e032e73c04da6))
* take incomplete dissolution dates into account when choosing the latest ontbonden partner in the callback translation ([1728363](https://github.com/wearefrank/haalcentraal-connector/commit/1728363e69d31f3bc234e41d972d5bc66cadfc82))

### 📝 Documentation

* explain the choice of partner for the partner name in the callback translation ([cd54308](https://github.com/wearefrank/haalcentraal-connector/commit/cd54308225ab944e55b68a8871338d31b43dd82a))

### 🧑‍💻 Code Refactoring

* choose callback/shadowdb route at runtime instead of via active attribute ([1923ba2](https://github.com/wearefrank/haalcentraal-connector/commit/1923ba2350b73c52687be1802553b412d83cca59))
* remove unused partner-level burgerlijke staat mapping from the callback translation ([619936e](https://github.com/wearefrank/haalcentraal-connector/commit/619936eb6b1a1692a5f4158fca45f8a3b7908514))

### ✅ Tests

* verify the callback sends burgerlijke staat "gehuwd" (2) when a marriage dissolution is only under investigation and has no date ([3b7d272](https://github.com/wearefrank/haalcentraal-connector/commit/3b7d272aab9897bf592367f83f56dcb733c29618))
* verify the callback sends burgerlijke staat "geregistreerd partner" (5) for a person with a dissolved marriage and an active registered partnership ([fabe6bc](https://github.com/wearefrank/haalcentraal-connector/commit/fabe6bc1d7617978217d28c24fed61649b21a1cf))
* verify the callback sends burgerlijke staat "gescheiden" (3) when the marriage was dissolved on an incomplete date (year and month only) ([3ecb53f](https://github.com/wearefrank/haalcentraal-connector/commit/3ecb53f3c4bbb1c498b9b3f63dbf8c1f5b7280fd))
* verify the callback sends burgerlijke staat as waardeOnbekend for a dissolved partner with an unknown type of verbintenis ([b9651fb](https://github.com/wearefrank/haalcentraal-connector/commit/b9651fbb901ea8a82cf4c6e08bc3f3f7ac95f61f))
* verify the callback sends burgerlijke staat as waardeOnbekend for an active partner with an unknown type of verbintenis ([34e6308](https://github.com/wearefrank/haalcentraal-connector/commit/34e6308a6fc4a9fe728e7173b29070943f65f492))
* verify the callback sends the burgerlijke staat of the most recently dissolved relation (6) for a person with multiple dissolved relations ([4820fe4](https://github.com/wearefrank/haalcentraal-connector/commit/4820fe45767813b6467e080998905db99a544feb))

## [1.24.22](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.21...v1.24.22) (2026-10-30)

### 🐛 Bug Fixes

* fixed burgelijke staat mapping in SOAP translation ([b801216](https://github.com/wearefrank/haalcentraal-connector/commit/b801216b8673f16943cec1f8c88850ae924f0a3f))

### 🧑‍💻 Code Refactoring

* take into account incomplete dates in 'ontbonden' sorting method ([d416915](https://github.com/wearefrank/haalcentraal-connector/commit/d416915c8568335a58b359bacdfaac9247e031d2))

### ✅ Tests

* verify burgerlijke staat is "geregistreerd partner" (5) for a person with an active registered partnership ([09cf2c3](https://github.com/wearefrank/haalcentraal-connector/commit/09cf2c3047c02eace44fab141c9c7b0ed2e287ec))
* verify burgerlijke staat is "gescheiden" (3) for a person with a dissolved marriage ([342aead](https://github.com/wearefrank/haalcentraal-connector/commit/342aead7a3aef048c607ae5dd261b72e1b6e9f8f))
* verify burgerlijke staat is "gescheiden" (3) when the marriage was dissolved on an incomplete date (year and month only) ([688cf79](https://github.com/wearefrank/haalcentraal-connector/commit/688cf79274d3703d5f32526874b750211d836bbe))
* verify burgerlijke staat is "partnerschap beëindigd" (6) for a person with a dissolved registered partnership ([af24859](https://github.com/wearefrank/haalcentraal-connector/commit/af24859835bed5eb0cc9dac421474e3621e458bd))
* verify burgerlijke staat stays "gehuwd" (2) when a marriage dissolution is only under investigation and has no date ([48e3115](https://github.com/wearefrank/haalcentraal-connector/commit/48e3115feff414b528dc085a04847a66556d1648))

## [1.24.21](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.20...v1.24.21) (2026-10-20)

### 🐛 Bug Fixes

* tijdvakRelatie missing in both soap and callback responses ([#419](https://github.com/wearefrank/haalcentraal-connector/issues/419)) ([9eb8e00](https://github.com/wearefrank/haalcentraal-connector/commit/9eb8e00859e32811bf10659e7eea49e33244537e))

## [1.24.20](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.19...v1.24.20) (2026-10-19)

### 🧑‍💻 Code Refactoring

* missing datumsluiting datumontbinding and redenontbinding ([#413](https://github.com/wearefrank/haalcentraal-connector/issues/413)) ([5a50523](https://github.com/wearefrank/haalcentraal-connector/commit/5a5052310e64b6c210e38af16e91065ba99ee6ff))

## [1.24.19](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.18...v1.24.19) (2026-10-15)

### 🤖 Build System

* **dependencies:** bump f!f version to 10.2.1-20261010.034831 ([#414](https://github.com/wearefrank/haalcentraal-connector/issues/414)) ([e5e3412](https://github.com/wearefrank/haalcentraal-connector/commit/e5e341228694ba655eb5f1b9111491d7d1a040e5))
* **dependencies:** bump f!f version to 10.3.0-20261010.042321 ([#410](https://github.com/wearefrank/haalcentraal-connector/issues/410)) ([d83e80c](https://github.com/wearefrank/haalcentraal-connector/commit/d83e80c8357028a899f554932dd5fd7dd4c22237))

## [1.24.18](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.17...v1.24.18) (2026-10-09)

### 🐛 Bug Fixes

* include BSN in callback when subscribing with persoonsSleutel. ([#409](https://github.com/wearefrank/haalcentraal-connector/issues/409)) ([7b39839](https://github.com/wearefrank/haalcentraal-connector/commit/7b39839f55f60d22c7ae68b98759151d72a6c302))

## [1.24.17](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.16...v1.24.17) (2026-10-07)

### 🧑‍💻 Code Refactoring

* add 'tijdvakRelatie' to 'inp.verblijftIn' BRP-Personen translation ([#401](https://github.com/wearefrank/haalcentraal-connector/issues/401)) ([4cd0ef1](https://github.com/wearefrank/haalcentraal-connector/commit/4cd0ef120f282b0fe7e25c6b73059a211c4336b9))
* add error handling for 'RaadpleegMetBurgerservicenummer' returning an empty list ([#396](https://github.com/wearefrank/haalcentraal-connector/issues/396)) ([7424b39](https://github.com/wearefrank/haalcentraal-connector/commit/7424b39f9c5c845919bb98c3d5851e5e04437f81))
* move sharedresource properties to /resources/DeploymentSpecifics.properties ([#395](https://github.com/wearefrank/haalcentraal-connector/issues/395)) ([935e364](https://github.com/wearefrank/haalcentraal-connector/commit/935e36463baf640a614df0ca9925904c90d4643a))
* remove obsolete manual oauth2 token request flow and simplify 'proefomgeving' related properties ([#397](https://github.com/wearefrank/haalcentraal-connector/issues/397)) ([daa6d43](https://github.com/wearefrank/haalcentraal-connector/commit/daa6d43f0d393321e046c3e0477cd933760003d5))

### 🤖 Build System

* **docker:** revert to MacGyver style custom code compilation and fix for jdk23+ compatibility ([#384](https://github.com/wearefrank/haalcentraal-connector/issues/384)) ([0e15c23](https://github.com/wearefrank/haalcentraal-connector/commit/0e15c23d85eff3914e611745fc51e4a3dc78d323))

## [1.24.16](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.15...v1.24.16) (2026-09-16)

### 🐛 Bug Fixes

* larva test ([4930bd7](https://github.com/wearefrank/haalcentraal-connector/commit/4930bd7ab4573403774891ac78ba28197bd0715e))

### ⏩ Reverts

* oath.enable propertie for backwards compatability ([43f9600](https://github.com/wearefrank/haalcentraal-connector/commit/43f9600bbfe33d4b23bd78efeaa22bd9546ba1d8))

### 🧑‍💻 Code Refactoring

* active property ([d02e0a1](https://github.com/wearefrank/haalcentraal-connector/commit/d02e0a1de8dd83a9516e5f9ee1b5e40e3b450139))
* cleanup active flags and move dedicated proefomgeving sender ([62be283](https://github.com/wearefrank/haalcentraal-connector/commit/62be28372b32186ad74a07435de466bd02375794))

## [1.24.15](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.14...v1.24.15) (2026-09-14)

### 🐛 Bug Fixes

* duplicate httpsessions in multiple configs ([#393](https://github.com/wearefrank/haalcentraal-connector/issues/393)) ([74d2332](https://github.com/wearefrank/haalcentraal-connector/commit/74d23320949e3ea61d972c306de984e6cefabb37))

## [1.24.14](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.13...v1.24.14) (2026-09-14)

### 🐛 Bug Fixes

* move sharedresource to common conf ([#392](https://github.com/wearefrank/haalcentraal-connector/issues/392)) ([30b2c5a](https://github.com/wearefrank/haalcentraal-connector/commit/30b2c5a932f1efb72888b28b0a7c62edb1a961e0))

## [1.24.13](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.12...v1.24.13) (2026-09-14)

### 🐛 Bug Fixes

* use sharedresourceref in callback sender ([#391](https://github.com/wearefrank/haalcentraal-connector/issues/391)) ([6fdc819](https://github.com/wearefrank/haalcentraal-connector/commit/6fdc819b86c7710446b162468e758063a4f9ae07))

## [1.24.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.11...v1.24.12) (2026-09-09)

### 🐛 Bug Fixes

* confginame ([5d2b443](https://github.com/wearefrank/haalcentraal-connector/commit/5d2b4430d34b78ede1e44a16a137ab6bd6162194))

## [1.24.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.10...v1.24.11) (2026-09-07)

### 🐛 Bug Fixes

* use old auth/sharedResource related properties as default for the new ones for backwards compatability ([0bec60d](https://github.com/wearefrank/haalcentraal-connector/commit/0bec60dffa7001429be8998ff36cbbf48fa197cb))

### 🧑‍💻 Code Refactoring

* implement none, mtls and oauth2 connectors as SharedResources for brp-bevragen to easily configure different auth methods ([#378](https://github.com/wearefrank/haalcentraal-connector/issues/378)) ([88d7cf6](https://github.com/wearefrank/haalcentraal-connector/commit/88d7cf66443337d833b41b7223ebf2f10fb845ec))

### 🤖 Build System

* **dependencies:** bump f!f version to 10.0.2-20260708.060525 ([#382](https://github.com/wearefrank/haalcentraal-connector/issues/382)) ([d6d3059](https://github.com/wearefrank/haalcentraal-connector/commit/d6d30596a55af76f2c671157f8e0a5a0aa7ceb09))

### 🔁 Continuous Integration

* execute semantic-release in root of repo instead of install folder so that .releaserc will be picked up ([#386](https://github.com/wearefrank/haalcentraal-connector/issues/386)) ([e57becb](https://github.com/wearefrank/haalcentraal-connector/commit/e57becb75c4ac6ca9c1f2c30d3ccdf385924baa3))
* refactor semantic-release dependency management ([#379](https://github.com/wearefrank/haalcentraal-connector/issues/379)) ([39edadf](https://github.com/wearefrank/haalcentraal-connector/commit/39edadf896e87092a2c977f68b5f7eae6c39efb1))

## [1.24.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.9...v1.24.10) (2026-06-24)

### 🧑‍💻 Code Refactoring

* remove endpointrouters ([94388bd](https://github.com/wearefrank/haalcentraal-connector/commit/94388bda3f56629328d9eb7cc80d2f7408398594))

### ✅ Tests

* change soap url ([faf222a](https://github.com/wearefrank/haalcentraal-connector/commit/faf222a8b611d12a6c6a6909fb200aa230f35ec3))
* disable test, can be removed ([dbdac58](https://github.com/wearefrank/haalcentraal-connector/commit/dbdac58cee3aeafab44defe1b7501be9582b2dab))
* fix test changes ([519ef0b](https://github.com/wearefrank/haalcentraal-connector/commit/519ef0be822f8eb4d7df5769464e4d23983888a8))

## [1.24.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.8...v1.24.9) (2026-06-12)

### 🧑‍💻 Code Refactoring

* add 'haalcentraal_cert_pass_authAlias' property to support providing keystore password via an authAlias ([0644634](https://github.com/wearefrank/haalcentraal-connector/commit/0644634973c2c6964b5319f364aa5be6c2c236a6))

## [1.24.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.7...v1.24.8) (2026-04-15)

### 🐛 Bug Fixes

* update xpathResult attribute in ReplacerPipe for overview parameter ([e821951](https://github.com/wearefrank/haalcentraal-connector/commit/e8219511a4942bf416ad243b37e3365485a3c6d6))

## [1.24.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.6...v1.24.7) (2026-04-08)

### 🐛 Bug Fixes

* add default values to resources.yml ([4adfd99](https://github.com/wearefrank/haalcentraal-connector/commit/4adfd99eea528e7926a0eaf15bcdbd68ceb498d6))

### 🧑‍💻 Code Refactoring

* Use maven to build custom code ([e305074](https://github.com/wearefrank/haalcentraal-connector/commit/e305074ab1e2ce6c24c86ca107e75ffd447bfc91))

### 🤖 Build System

* **dependencies:** bump f!f version to 10.0.0-20260117.042331 ([4a2f072](https://github.com/wearefrank/haalcentraal-connector/commit/4a2f072aa2049d80e55e8c02ffd6664f6033acc1))
* **dependencies:** bump f!f version to 10.0.0-20260203.042333 ([3aceb72](https://github.com/wearefrank/haalcentraal-connector/commit/3aceb726c5090dfd1856a64846e7b09e95cd16fa))

### 🔁 Continuous Integration

* only copy java folder in build stage ([f6b5758](https://github.com/wearefrank/haalcentraal-connector/commit/f6b5758b22020d6af93172b09ae2ed08fae513c4))

## [1.24.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.5...v1.24.6) (2026-03-09)

### 🤖 Build System

* **dependencies:** bump the github-actions group across 1 directory with 4 updates ([75bbd2c](https://github.com/wearefrank/haalcentraal-connector/commit/75bbd2c6052ccd3679a6a50c811664e3456887c0))

## [1.24.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.4...v1.24.5) (2026-02-18)

### 🤖 Build System

* **dependencies:** bump the github-actions group across 1 directory with 7 updates ([394c615](https://github.com/wearefrank/haalcentraal-connector/commit/394c61504e701634ad9e23eb185104103a6d52f9))

## [1.24.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.3...v1.24.4) (2026-02-05)

### 🐛 Bug Fixes

* Add h2 support ([186fbe0](https://github.com/wearefrank/haalcentraal-connector/commit/186fbe0364811a4f30fb222f820817d222f433d4))

### 🤖 Build System

* **dependencies:** bump f!f version to 9.4.1 ([09789e7](https://github.com/wearefrank/haalcentraal-connector/commit/09789e7161beca4715aaa6bfef98d14ab0312638))

## [1.24.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.2...v1.24.3) (2026-01-20)

### 🐛 Bug Fixes

* Merge pull request [#303](https://github.com/wearefrank/haalcentraal-connector/issues/303) from wearefrank/custom-code-technical-debt ([d71b16c](https://github.com/wearefrank/haalcentraal-connector/commit/d71b16ce7de78799b018cd3f91affd3cca7011e9))

## [1.24.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.1...v1.24.2) (2025-11-10)

### 🐛 Bug Fixes

* Merge pull request [#276](https://github.com/wearefrank/haalcentraal-connector/issues/276) from wearefrank/update-ff ([c83a211](https://github.com/wearefrank/haalcentraal-connector/commit/c83a211d263afd4ff217cec4d743ee8510e1b5f3))
* Update frank!framework to 9.3.1 ([a6a180d](https://github.com/wearefrank/haalcentraal-connector/commit/a6a180d9a5749bf17f9521f1a6ae7cc0eb802d41))

## [1.24.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.24.0...v1.24.1) (2025-10-28)

### 🐛 Bug Fixes

* double input processing ([b182a18](https://github.com/wearefrank/haalcentraal-connector/commit/b182a1888f7bdd2d98f9c910b428f85c1b651dc2))

## [1.24.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.23.2...v1.24.0) (2025-10-27)

### 🍕 Features

* add mock brp for dev environment ([e67f485](https://github.com/wearefrank/haalcentraal-connector/commit/e67f48547b50d55012a0190a2f8394837de2181e))

## [1.23.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.23.1...v1.23.2) (2025-10-27)

### 🤖 Build System

* **dependencies:** update node-version in workflow to v24 ([b3456d6](https://github.com/wearefrank/haalcentraal-connector/commit/b3456d6110869178a970bbb0dc75f9b2c52ceb6b))

### 🔁 Continuous Integration

* workflow for cleaning up run artifact after workflow completion ([0225b97](https://github.com/wearefrank/haalcentraal-connector/commit/0225b97fc915dcd015557130e82cdd212b75bd3f))

## [1.23.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.23.0...v1.23.1) (2025-10-13)

### 🐛 Bug Fixes

* Merge pull request [#263](https://github.com/wearefrank/haalcentraal-connector/issues/263) from wearefrank/bump-f!f-version-to-9.3.0 ([92385a8](https://github.com/wearefrank/haalcentraal-connector/commit/92385a8c7c279c964e1c4b4650e72107a26fa20c))

### 🤖 Build System

* **dependencies:** bump f!f version to 9.3.0 ([747f351](https://github.com/wearefrank/haalcentraal-connector/commit/747f351c2e4c3c12b2f1a5abe3ac115b76ffd12b))

## [1.23.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.24...v1.23.0) (2025-10-10)

### 🍕 Features

* Merge pull request [#260](https://github.com/wearefrank/haalcentraal-connector/issues/260) from wearefrank/bump-f!f-version-to-9.3.0-20251004.042332 ([1504c23](https://github.com/wearefrank/haalcentraal-connector/commit/1504c23ea991527cd0f36ee0b6b572b9a9f84d2f))

### 🤖 Build System

* **dependencies:** bump f!f version to 9.3.0-20251004.042332 ([6c173be](https://github.com/wearefrank/haalcentraal-connector/commit/6c173be97a316b01695dbd85d6c773dc27f1d4cf))

## [1.22.24](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.23...v1.22.24) (2025-10-10)

### 🐛 Bug Fixes

* add dummy tags for post-processing ([747253b](https://github.com/wearefrank/haalcentraal-connector/commit/747253bf250277e05be5fb2503699742ecb51dcd))
* double fields ([a7e80fb](https://github.com/wearefrank/haalcentraal-connector/commit/a7e80fbc131a3e75fb9224e7825ea680d248786a))
* only allow letters in huisletter ([b46803c](https://github.com/wearefrank/haalcentraal-connector/commit/b46803c215f98628f55bcb0de1a0fff554ed60a2))

## [1.22.23](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.22...v1.22.23) (2025-09-19)

### 🐛 Bug Fixes

* update callback mutatiesoort from 'W' to 'T' ([fab1cfd](https://github.com/wearefrank/haalcentraal-connector/commit/fab1cfd5f98b9d4d9241ff447a43c64e94bd76af))

## [1.22.22](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.21...v1.22.22) (2025-07-15)

### 🐛 Bug Fixes

* field typo ([236667e](https://github.com/wearefrank/haalcentraal-connector/commit/236667eb317341e595c11a76f5ae03991dd8096d))

## [1.22.21](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.20...v1.22.21) (2025-07-10)

### 🐛 Bug Fixes

* remove reference to removed forward ([d7fda30](https://github.com/wearefrank/haalcentraal-connector/commit/d7fda30736ab916b95eca840c43a7d5eac33d9a4))

## [1.22.20](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.19...v1.22.20) (2025-07-10)

### 🐛 Bug Fixes

* add scope to sender ([3f5b347](https://github.com/wearefrank/haalcentraal-connector/commit/3f5b347b65ec02a48d2c5cc2e0188723cd57709b))
* custom resourceserver attribute ([fde5555](https://github.com/wearefrank/haalcentraal-connector/commit/fde555517d4d154a42a2b550c8ca7169725cc1da))
* move oauth logic to diginetwerk sender ([84ae1c3](https://github.com/wearefrank/haalcentraal-connector/commit/84ae1c3e2742854fc6b5a374160c3b51dafc1f8b))

## [1.22.19](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.18...v1.22.19) (2025-07-10)

### 🐛 Bug Fixes

* Merge pull request [#227](https://github.com/wearefrank/haalcentraal-connector/issues/227) from wearefrank/revert-oauth-properties ([1b88321](https://github.com/wearefrank/haalcentraal-connector/commit/1b883213ff0ddc2190872ad997ef47809c7591c4))

### ⏩ Reverts

* Revert "enable oauth through properties" ([ce6151f](https://github.com/wearefrank/haalcentraal-connector/commit/ce6151ffdcba95dafaafd1d111d2222c1f92ffd2))
* Revert "fix: add scope to httpsender" ([f852ab0](https://github.com/wearefrank/haalcentraal-connector/commit/f852ab094b9ca23ea086e72b33e2e1ea0690b2ad))

## [1.22.18](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.17...v1.22.18) (2025-07-09)

### 🐛 Bug Fixes

* add soap headers to callback ([bc9ccda](https://github.com/wearefrank/haalcentraal-connector/commit/bc9ccdafed59c897b13a782756eb5d9166051a8a))

## [1.22.17](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.16...v1.22.17) (2025-07-09)

### 🐛 Bug Fixes

* add scope to httpsender ([f4d90c3](https://github.com/wearefrank/haalcentraal-connector/commit/f4d90c3ed9e872aba1a0066d65afed1e5220fc90))

## [1.22.16](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.15...v1.22.16) (2025-07-08)

### 🐛 Bug Fixes

* Merge pull request [#222](https://github.com/wearefrank/haalcentraal-connector/issues/222) from wearefrank/oauth-properties ([2616195](https://github.com/wearefrank/haalcentraal-connector/commit/2616195be90a5f082b9cff8629de668aa7ef7c64))
* typo ([58f739d](https://github.com/wearefrank/haalcentraal-connector/commit/58f739d30fa0736013b42df778097422f0de1040))

## [1.22.15](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.14...v1.22.15) (2025-06-30)

### 🐛 Bug Fixes

* Merge pull request [#217](https://github.com/wearefrank/haalcentraal-connector/issues/217) from wearefrank/fix-forward ([9a15fe2](https://github.com/wearefrank/haalcentraal-connector/commit/9a15fe24a518e6a4f5eb741bea203bc205ed8cb3))

## [1.22.14](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.13...v1.22.14) (2025-06-24)

### 🐛 Bug Fixes

* add envelope around callback message ([71e0cf1](https://github.com/wearefrank/haalcentraal-connector/commit/71e0cf1f32e6acca8644337ee01de919eac52eb5))

## [1.22.13](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.12...v1.22.13) (2025-06-18)

### 🐛 Bug Fixes

* remove capitalization from property ([7c65120](https://github.com/wearefrank/haalcentraal-connector/commit/7c65120b9b7d45f449c2d71bfd60f916f45a5d1b))

## [1.22.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.11...v1.22.12) (2025-06-12)

### 🐛 Bug Fixes

* error to badrequest ([b79d5d1](https://github.com/wearefrank/haalcentraal-connector/commit/b79d5d1607a971842190345b8cc9809c36542c0a))
* jsonnet filters bsn ([19db1e7](https://github.com/wearefrank/haalcentraal-connector/commit/19db1e70c15aa95c6dafda850a9326f9804da613))
* sleutel to bsn for shadow compare ([eaaee99](https://github.com/wearefrank/haalcentraal-connector/commit/eaaee99078921a2e3e27edafef80ed561f04344d))
* test ([f0b8bb1](https://github.com/wearefrank/haalcentraal-connector/commit/f0b8bb15fd6dfeed0b7d9abf3de4e1cebb83f2fd))

### 🧑‍💻 Code Refactoring

* better filtering ([cb57fb4](https://github.com/wearefrank/haalcentraal-connector/commit/cb57fb4e24963d0558ee6b98c0e033b1311cd779))

### ✅ Tests

* larva for persoonssleutels ([2ecfe0f](https://github.com/wearefrank/haalcentraal-connector/commit/2ecfe0f65291fdaebb392da7f5c0018010099dfe))

## [1.22.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.10...v1.22.11) (2025-06-06)

### 🐛 Bug Fixes

* add property to disable shadow database sender, when callback is enabled ([f7da30d](https://github.com/wearefrank/haalcentraal-connector/commit/f7da30da1aa65f351be87b089a588506347da946))
* date formatting for datumVerkrijgingVerblijfstitel ([6ad3edc](https://github.com/wearefrank/haalcentraal-connector/commit/6ad3edcfc5e25c8930838f60450998dcd4f99a89))
* date formatting in mapping ([ec4a74a](https://github.com/wearefrank/haalcentraal-connector/commit/ec4a74af575105a701cdd5a69e44392dca6bcd91))

### 🧑‍💻 Code Refactoring

* Extract persoonssleutel logic to module ([166f871](https://github.com/wearefrank/haalcentraal-connector/commit/166f8711be0094051aa0266eb2016959d249fc74))

## [1.22.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.9...v1.22.10) (2025-06-06)

### 🐛 Bug Fixes

* remove quotes from SoapAction for parsing ([0f7a984](https://github.com/wearefrank/haalcentraal-connector/commit/0f7a984ca9fa2beaee42cc4349576883be4e6411))

## [1.22.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.8...v1.22.9) (2025-05-27)

### 🐛 Bug Fixes

* Merge pull request [#196](https://github.com/wearefrank/haalcentraal-connector/issues/196) from wearefrank/file-overwrite ([c68413c](https://github.com/wearefrank/haalcentraal-connector/commit/c68413cd543d1c755eb326a93dfcada93f52f716))
* overwrite file on startup ([4bd1b7f](https://github.com/wearefrank/haalcentraal-connector/commit/4bd1b7f66aac9d6f48fc718d7bb63379f51b13d8))
* prevent looping ([38deed2](https://github.com/wearefrank/haalcentraal-connector/commit/38deed2caf52c580fc8fde639244cebaf735fe22))
* property name ([64c38ec](https://github.com/wearefrank/haalcentraal-connector/commit/64c38ec1961bac82399cb0b6996ddadd0766028d))

## [1.22.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.7...v1.22.8) (2025-05-23)

### 🐛 Bug Fixes

* move properties to resource folder ([e22fab4](https://github.com/wearefrank/haalcentraal-connector/commit/e22fab41261d81f02ea704415bcb4e4371876361))

## [1.22.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.6...v1.22.7) (2025-05-21)

### 🐛 Bug Fixes

* add administratie field to fo03 mapping ([6f2a892](https://github.com/wearefrank/haalcentraal-connector/commit/6f2a892ae9c2068f7eb18126b5273e6076926ea8))
* add bsn guard to prevent malformed input processing ([ac39a72](https://github.com/wearefrank/haalcentraal-connector/commit/ac39a7295ef8576ddd4d4bf519b0c47be463bf0b))
* FO03 message corrections ([58cdd26](https://github.com/wearefrank/haalcentraal-connector/commit/58cdd26a818fce61726b0c5b00fd70c8d9803aaf))
* generate new referentienummer ([e785955](https://github.com/wearefrank/haalcentraal-connector/commit/e785955316e961e2279f87dae7236fa39db22a47))
* remove fault wrap ([7336d30](https://github.com/wearefrank/haalcentraal-connector/commit/7336d300476715c05742d3ae4486d4f442f0d205))
* remove gebruiker from Bv03 response ([972bfc3](https://github.com/wearefrank/haalcentraal-connector/commit/972bfc3132e410bd6daade9f26e829d3ced78dc2))
* set tijdstipBericht to time of creation ([b92e1ad](https://github.com/wearefrank/haalcentraal-connector/commit/b92e1ad8d2a3f3e5586bd302056e0f1a48d59d19))
* update timestamp formatting ([6fc96b4](https://github.com/wearefrank/haalcentraal-connector/commit/6fc96b4ede4c305c3c4a214f9a0c82fd8ca3e65e))

## [1.22.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.5...v1.22.6) (2025-05-20)

### 🐛 Bug Fixes

* create token file on startup ([259c308](https://github.com/wearefrank/haalcentraal-connector/commit/259c308c0c35ef9d4707b6a6df2bc2018137cdda))
* more token stuff ([0390ac5](https://github.com/wearefrank/haalcentraal-connector/commit/0390ac5a63a873f115e3527eb38380d5d10610cc))
* oauth enabled property ([fa0efa8](https://github.com/wearefrank/haalcentraal-connector/commit/fa0efa8fdf30d81c669db2c31c2e48915c6eac72))

## [1.22.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.4...v1.22.5) (2025-05-16)

### 🐛 Bug Fixes

* bag keys finally ([8996b5e](https://github.com/wearefrank/haalcentraal-connector/commit/8996b5e45aded68e89ef09d85c02c8d6823a03b7))

## [1.22.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.3...v1.22.4) (2025-05-15)

### 🐛 Bug Fixes

* use type column to specify object type of bag object when retrieving keys from db ([90f8e3a](https://github.com/wearefrank/haalcentraal-connector/commit/90f8e3a7d4dc9dff75368e3a80bfb7fe0e95de6d))

## [1.22.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.2...v1.22.3) (2025-05-15)

### 🐛 Bug Fixes

* last things for bagkeys ([e5ece15](https://github.com/wearefrank/haalcentraal-connector/commit/e5ece15fb853ff6fa1c1d788bdff301159d63641))

## [1.22.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.1...v1.22.2) (2025-05-13)

### 🐛 Bug Fixes

* add back token to sender ([46df672](https://github.com/wearefrank/haalcentraal-connector/commit/46df672131a032b9bfd5afcb8522e97439545eba))

## [1.22.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.22.0...v1.22.1) (2025-05-13)

### 🐛 Bug Fixes

* add back retry loop ([206eca0](https://github.com/wearefrank/haalcentraal-connector/commit/206eca065e8fde62d42c6a2cf0331bf36ee647bb))
* revert oauth changes ([238de1d](https://github.com/wearefrank/haalcentraal-connector/commit/238de1dbc113b9a7490013e06d3a18fd9b5f0cb6))

### ⏩ Reverts

* Revert "remove scheduled token refresh" ([6dd5a47](https://github.com/wearefrank/haalcentraal-connector/commit/6dd5a47233d769140e731bcd1075bcfd100b33ec))

## [1.22.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.10...v1.22.0) (2025-05-09)

### 🍕 Features

* bag keys for brp callback ([cc0c976](https://github.com/wearefrank/haalcentraal-connector/commit/cc0c97605bd3604e19e0995d9cdf2a5f2f6124bc))

### 🐛 Bug Fixes

* commit computeKeyStates.xsl ([c0ab091](https://github.com/wearefrank/haalcentraal-connector/commit/c0ab091b9f89c2f4d28af0d277afbeb6bc5db097))
* commit processBulkImportBAG adapter ([338d4e1](https://github.com/wearefrank/haalcentraal-connector/commit/338d4e15e8fdbd310f2a44dbbe62e00f6e1521cf))

## [1.21.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.9...v1.21.10) (2025-05-08)

### 🐛 Bug Fixes

* Merge pull request [#173](https://github.com/wearefrank/haalcentraal-connector/issues/173) from wearefrank/revert-auth-method ([be49b8b](https://github.com/wearefrank/haalcentraal-connector/commit/be49b8b84bcadb4353601e57af30e47f0e68d481))

### ⏩ Reverts

* Revert "change auth method to query params" ([82781ef](https://github.com/wearefrank/haalcentraal-connector/commit/82781ef9ecc352ac3f1a53f3c5472be40468904c))

## [1.21.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.8...v1.21.9) (2025-05-08)

### 🐛 Bug Fixes

* bump ([4cabeb5](https://github.com/wearefrank/haalcentraal-connector/commit/4cabeb56a0e0ba1f756fb36f125e067dab8a2e32))

## [1.21.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.7...v1.21.8) (2025-05-08)

### 🐛 Bug Fixes

* bump ([0164778](https://github.com/wearefrank/haalcentraal-connector/commit/0164778293389d9e50edac49da4d32483789de66))

## [1.21.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.6...v1.21.7) (2025-05-08)

### 🐛 Bug Fixes

* remove unused credential properties ([258e53e](https://github.com/wearefrank/haalcentraal-connector/commit/258e53e6fcfe56e73a365f51c5e6c5b015fadfc9))

### 🤖 Build System

* **dependencies:** bump f!f version to 9.2.0-20250508.042328 ([87b02a9](https://github.com/wearefrank/haalcentraal-connector/commit/87b02a9e283a4902c36afd13f262fe92cd55ea2a))

## [1.21.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.5...v1.21.6) (2025-05-01)

### 🐛 Bug Fixes

*  endpoint definition ([12325e1](https://github.com/wearefrank/haalcentraal-connector/commit/12325e1dd52b821299df0296c1ee91a80379d439))

## [1.21.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.4...v1.21.5) (2025-04-30)

### 🧑‍💻 Code Refactoring

* remove token flow from brp flow ([1e598a3](https://github.com/wearefrank/haalcentraal-connector/commit/1e598a3ea6e3d06e52e7c085079b10c72ca53217))

## [1.21.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.3...v1.21.4) (2025-04-30)

### 🐛 Bug Fixes

* root tag warning ([0c7f5ea](https://github.com/wearefrank/haalcentraal-connector/commit/0c7f5eacd4dbf08dda3b15a2f530dd545491dbb9))

### 🤖 Build System

* **dependencies:** bump f!f version to 9.2.0-20250430.042328 ([c49b7ea](https://github.com/wearefrank/haalcentraal-connector/commit/c49b7eac4e49fbc7a9ff65816368804dd8b1b75c))

## [1.21.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.2...v1.21.3) (2025-04-17)

### 🐛 Bug Fixes

* use httpsender oauth implementation ([728afcd](https://github.com/wearefrank/haalcentraal-connector/commit/728afcd31a97f940be2e2238ab379f3661e30a2f))

## [1.21.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.1...v1.21.2) (2025-04-14)

### 🐛 Bug Fixes

* move variable from secrets ([1b05952](https://github.com/wearefrank/haalcentraal-connector/commit/1b059521e5db27f3e542f36f2cb1fb23d98d5801))
* set docker.io as registry prefix ([bd7219f](https://github.com/wearefrank/haalcentraal-connector/commit/bd7219f877fb438dc05ca46fba3ca922c9dc24bd))

## [1.21.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.21.0...v1.21.1) (2025-04-14)

### 🐛 Bug Fixes

* set app_version to version-next ([0cb1e21](https://github.com/wearefrank/haalcentraal-connector/commit/0cb1e21d3f13ac57c64fcb2042f28e64b7175e19))
* update template variables ([c6f383a](https://github.com/wearefrank/haalcentraal-connector/commit/c6f383aa134d074caf087ba5c66a0dfa1c5fb16e))
* version tag ([4545562](https://github.com/wearefrank/haalcentraal-connector/commit/4545562de49de6dc3c70bdbd968c30d6a6259bd6))

## [1.21.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.20.3...v1.21.0) (2025-04-10)

### 🍕 Features

* only use hash comparison ([a2fc10a](https://github.com/wearefrank/haalcentraal-connector/commit/a2fc10a1e7e3bd8d2de2ecd0a59863f547f7e3e8))

### 🐛 Bug Fixes

* bump ([2c2ba0d](https://github.com/wearefrank/haalcentraal-connector/commit/2c2ba0df1d5903f37535e1da37b28f8171e48ce8))
* current tests pass again ([33e624d](https://github.com/wearefrank/haalcentraal-connector/commit/33e624d1744c3d5b4309fef0445647e7aa3f639f))
* revert ci changes ([a3a37eb](https://github.com/wearefrank/haalcentraal-connector/commit/a3a37eb61f23fcdfc02a7ce7de985d36156b441e))
* set version to latest ([746b985](https://github.com/wearefrank/haalcentraal-connector/commit/746b985923ee3cc49e781629e6fa780bc13ba5fc))

### 🧑‍💻 Code Refactoring

* change pipe names ([92fe415](https://github.com/wearefrank/haalcentraal-connector/commit/92fe415df2d0f0f67f060b1b80aca54117f8e890))
* forward path ([c1ec090](https://github.com/wearefrank/haalcentraal-connector/commit/c1ec0907cb14a29f63ccedf023a1e6b3cee5e4d8))
* rename pipename and add comment ([3e259a4](https://github.com/wearefrank/haalcentraal-connector/commit/3e259a4e0cdb6d274c0349a40f8d5f4c4390a4e9))

## [1.20.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.20.2...v1.20.3) (2025-03-26)

### 🤖 Build System

* **dependencies:** bump f!f version to 9.1.0-20250326.042330 ([30c3650](https://github.com/wearefrank/haalcentraal-connector/commit/30c36502ba353b71066605e9f7fc8217a22c7247))
* **dependencies:** bump f!f version to 9.1.0-20250326.042330 ([f86ca3f](https://github.com/wearefrank/haalcentraal-connector/commit/f86ca3ff71a6cb59895c43a95565a98338145e55))

## [1.20.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.20.1...v1.20.2) (2025-03-26)

### 🐛 Bug Fixes

* pipe order ([0b64927](https://github.com/wearefrank/haalcentraal-connector/commit/0b6492738ac31d78f841c5931a5f119a3cc8db9a))

## [1.20.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.20.0...v1.20.1) (2025-03-26)

### 🤖 Build System

* **dependencies:** bump f!f version to 9.1.0-20250322.042332 ([0fbc437](https://github.com/wearefrank/haalcentraal-connector/commit/0fbc437ed0b27fffd4fb8b00875e64125bfb2c47))

## [1.20.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.19.1...v1.20.0) (2025-03-21)

### 🍕 Features

* create personal key to return in VA ([6b42ffd](https://github.com/wearefrank/haalcentraal-connector/commit/6b42ffd8ed2d2f9f80e557aa1b1ccc49358d8973))

### 🐛 Bug Fixes

* add input for hash pipe ([dfaaacf](https://github.com/wearefrank/haalcentraal-connector/commit/dfaaacf9b5b3baef87a69f486d0d379d4af6feae))
* add keys on bulkimport ([7a01418](https://github.com/wearefrank/haalcentraal-connector/commit/7a014189e221e2a3482fce7af48b6a7df485b31c))
* prevent key overwrite after database insert ([43151fb](https://github.com/wearefrank/haalcentraal-connector/commit/43151fb26405ba2c8cff82491916476b48b6ace7))
* remove auto increment ([0d8810a](https://github.com/wearefrank/haalcentraal-connector/commit/0d8810a6e23ec17b640b44908722af49dff3cb86))

## [1.19.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.19.0...v1.19.1) (2025-03-13)

### 🐛 Bug Fixes

* change docker compose files ([64f221e](https://github.com/wearefrank/haalcentraal-connector/commit/64f221e15af14f9fab0f32c89616d2edea9d6849))

## [1.19.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.18.3...v1.19.0) (2025-03-10)

### 🍕 Features

* add active attribute to adapters ([9615cd6](https://github.com/wearefrank/haalcentraal-connector/commit/9615cd6dcfff40dce12ffe013b6a38bc2af567fd))

## [1.18.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.18.2...v1.18.3) (2025-03-06)

### 🐛 Bug Fixes

* add larva scenarios run to release workflow ([f9afb3f](https://github.com/wearefrank/haalcentraal-connector/commit/f9afb3f0f7406b8c5be2ad7bfcd14694070c89d4))
* move ff version back to 03-01 ([e2c7c2e](https://github.com/wearefrank/haalcentraal-connector/commit/e2c7c2e747b0f0683c31766e266a6f0bf36412c9))
* release.yml remove dependency for run larva job ([8f34fd9](https://github.com/wearefrank/haalcentraal-connector/commit/8f34fd9bcb7f920168f59886a6484222f261a912))
* remove run til healthy from release workflow ([4408d07](https://github.com/wearefrank/haalcentraal-connector/commit/4408d0781592d73e1d3de61e3244c1c13abe2e41))
* update according to comparisons GWS Nedmag VS Haalcentraal ([8fbd015](https://github.com/wearefrank/haalcentraal-connector/commit/8fbd015092a40b81d30ed6f2d3c421025ac86ec9))

### 🤖 Build System

* **dependencies:** bump f!f version to 9.1.0-20250305.042327 ([1743472](https://github.com/wearefrank/haalcentraal-connector/commit/17434723113a486c1e6e8b2d0db63a9548bf1df8))

## [1.18.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.18.1...v1.18.2) (2025-03-04)

### 🐛 Bug Fixes

* van-tot bsn now works with leading 0 ([289a5a5](https://github.com/wearefrank/haalcentraal-connector/commit/289a5a5391246c8b804db08c02db8a1a2499951c))

## [1.18.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.18.0...v1.18.1) (2025-02-26)

### 🐛 Bug Fixes

* remove warnings ([e719133](https://github.com/wearefrank/haalcentraal-connector/commit/e719133489cd12889d57035bea37822be38aaa09))

## [1.18.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.6...v1.18.0) (2025-02-26)

### 🍕 Features

* add keys to subscription storage ([df6030a](https://github.com/wearefrank/haalcentraal-connector/commit/df6030a84c4b5ca299ae968fed66c0a56baebad4))

### 🐛 Bug Fixes

* add keys to subscription data ([41f0958](https://github.com/wearefrank/haalcentraal-connector/commit/41f095823deda64701f6c0917ac5db991c38da30))
* changeset name trailing space ([79e289b](https://github.com/wearefrank/haalcentraal-connector/commit/79e289b5101c35886d2d17529e4b6bb52540c4a1))
* looping over subscribers ([73b1cb2](https://github.com/wearefrank/haalcentraal-connector/commit/73b1cb2d2b01e06f17631a4bd6c0864b33d390ec))
* nested personen object and larva test update ([88adae1](https://github.com/wearefrank/haalcentraal-connector/commit/88adae1ed9f1ae86e0fd478aebee69284bfb230e))

### 🧑‍💻 Code Refactoring

* json string concat to jsonnet ([445722b](https://github.com/wearefrank/haalcentraal-connector/commit/445722bb1cc7b03a8e7307889ebd5c0f8805471a))

## [1.17.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.5...v1.17.6) (2025-02-20)

### 🐛 Bug Fixes

* regex npe custom code update ([7469d68](https://github.com/wearefrank/haalcentraal-connector/commit/7469d68b146222ccbe5bcce79640dfc78dad3490))
* set ff back to latest ([6d155e6](https://github.com/wearefrank/haalcentraal-connector/commit/6d155e631bde731e249985fa93981dd71f190f40))
* use ladybug retention period name ([b2f2f19](https://github.com/wearefrank/haalcentraal-connector/commit/b2f2f19aaefcc125f0e6e6a207c337d3227b68c2))

### 🧑‍💻 Code Refactoring

* remove custom DatabaseStorage class ([2a66966](https://github.com/wearefrank/haalcentraal-connector/commit/2a66966c1e26e279a33387b84f225405011e1cf2))
* remove custom regexmetadatafieldextractor class and move to fixed SessionKeyMetadataFieldExtractor ([d1897dc](https://github.com/wearefrank/haalcentraal-connector/commit/d1897dc3a1edf770c3b6440db514d5df192f0f75))

## [1.17.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.4...v1.17.5) (2025-02-19)

### 🧑‍💻 Code Refactoring

* good to bad ([9e4d775](https://github.com/wearefrank/haalcentraal-connector/commit/9e4d77555cc585edf51596372fddc6a7a646f22f))

## [1.17.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.3...v1.17.4) (2025-02-19)

### 🐛 Bug Fixes

* set ff version to 9.1.0-20250212.042323 ([a9eb069](https://github.com/wearefrank/haalcentraal-connector/commit/a9eb0699e36ce7966810822e1d1082777a42eb9f))

## [1.17.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.2...v1.17.3) (2025-02-13)

### 🐛 Bug Fixes

* missing person information ([6bdfd04](https://github.com/wearefrank/haalcentraal-connector/commit/6bdfd04eced9f643fe04103bd24104e2a45562ad))

## [1.17.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.1...v1.17.2) (2025-02-13)

### 🐛 Bug Fixes

* add mutatiesoort to callback task and callback message ([05bf3ca](https://github.com/wearefrank/haalcentraal-connector/commit/05bf3ca3468b6011d9b9046b1a954483f88bba14))
* mapping ([a582796](https://github.com/wearefrank/haalcentraal-connector/commit/a582796b5ec5a77315a3bce92fc036167e5ff2e0))
* unwrap soap message ([52253c5](https://github.com/wearefrank/haalcentraal-connector/commit/52253c50b7026140c01c046dca74bd4fd4c6b850))
* uuid variable ([417ed4c](https://github.com/wearefrank/haalcentraal-connector/commit/417ed4c9ca156c2783e14b8198e9c586c215f776))

## [1.17.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.17.0...v1.17.1) (2025-02-06)

### 🐛 Bug Fixes

* kennisgevingen ([66a18b7](https://github.com/wearefrank/haalcentraal-connector/commit/66a18b78d0671c0ab12d678ec124abe76fc9f782))
* larva test update ([5afa44c](https://github.com/wearefrank/haalcentraal-connector/commit/5afa44c734f4fb8b94c5b02de84c84a71736b856))
* missing value ([0cfb9b4](https://github.com/wearefrank/haalcentraal-connector/commit/0cfb9b4f6c9192888d55dcefabf890ca6614fbf8))
* remove unused the property ([084c0d3](https://github.com/wearefrank/haalcentraal-connector/commit/084c0d365de1b522eeef1acdba51318fac18b95e))

## [1.17.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.16.1...v1.17.0) (2025-01-31)

### 🍕 Features

* add custom code ladybug bugfix ([18762a1](https://github.com/wearefrank/haalcentraal-connector/commit/18762a1304619b43381916ba63d06f21a4371526))

### 🐛 Bug Fixes

* prevent null string from passing to matcher ([e31324b](https://github.com/wearefrank/haalcentraal-connector/commit/e31324b1d024b1a5f0f78e7fff2411c282a70a1d))

## [1.16.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.16.0...v1.16.1) (2025-01-29)

### 🐛 Bug Fixes

* check the response if the title is exists ([0f03d32](https://github.com/wearefrank/haalcentraal-connector/commit/0f03d32bd932e5760255631914209c0df0b778ff))
* error handling ([68b1011](https://github.com/wearefrank/haalcentraal-connector/commit/68b101186be43f055ca33d4ccc161406dffc32b3))

## [1.16.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.7...v1.16.0) (2025-01-28)

### 🍕 Features

* endpoint switch ([2cf9154](https://github.com/wearefrank/haalcentraal-connector/commit/2cf9154ef54f9e06c9b6db40d02da6b039652ac6))
* use both input and output ([630b9ce](https://github.com/wearefrank/haalcentraal-connector/commit/630b9ce1412654cc8ad8b778c7d40be848c2ce65))

### 🐛 Bug Fixes

* remove deleted code path from custom code compiler ([812f5de](https://github.com/wearefrank/haalcentraal-connector/commit/812f5de7da4db43923a9b23a58ba6d946d309cf9))
* remove the namespaces ([8e31896](https://github.com/wearefrank/haalcentraal-connector/commit/8e31896a9309635a9e841e386e4c46023563ff9e))
* update larva scenarios ([efc37a3](https://github.com/wearefrank/haalcentraal-connector/commit/efc37a3cbaa206ff061758c7699cc8e42b7e31fd))

### 🧑‍💻 Code Refactoring

* use different MetadataFieldExtractor ([3346e08](https://github.com/wearefrank/haalcentraal-connector/commit/3346e0835578795f411633b23e9ffa7182674e86))

## [1.15.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.6...v1.15.7) (2025-01-20)

### 🐛 Bug Fixes

* request types for apps ([de3f70e](https://github.com/wearefrank/haalcentraal-connector/commit/de3f70e904ea195f8509a151d390cbd53ae5c3a0))

## [1.15.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.5...v1.15.6) (2025-01-17)

### 🐛 Bug Fixes

* add delay back to loop ([483640f](https://github.com/wearefrank/haalcentraal-connector/commit/483640f30d363ad8b6cd8dbbf832d2c981cfc68a))
* check if adapters are running before starting larva scenario's ([35cf2b2](https://github.com/wearefrank/haalcentraal-connector/commit/35cf2b21f2c904d41fe69f2ae45f4d4fd11ee187))

## [1.15.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.4...v1.15.5) (2025-01-17)

### 🐛 Bug Fixes

* disable console auth for CI testing ([f1ece3b](https://github.com/wearefrank/haalcentraal-connector/commit/f1ece3bd018d9c0aa4891f93113a7a20bf55c500))
* remove stagespecifics_CI ([3f406df](https://github.com/wearefrank/haalcentraal-connector/commit/3f406dfddd07848350cb475e57fe8e42adf0ecad))
* run with isDiginetwerk=false ([f45fbfb](https://github.com/wearefrank/haalcentraal-connector/commit/f45fbfb80d018d83ac3bee08a7087c46619844f7))
* test running in CI with custom DTAP stage ([190ba34](https://github.com/wearefrank/haalcentraal-connector/commit/190ba34560c7d50b97d6fa75b58691bb2b7a6691))
* try specifying all env vars in startup command ([1ab7670](https://github.com/wearefrank/haalcentraal-connector/commit/1ab7670f51f93176cf6b54cb06e39bd1fa93f54f))

### 🧑‍💻 Code Refactoring

* adjust image name ([c1735d6](https://github.com/wearefrank/haalcentraal-connector/commit/c1735d679d4259e3cb32f9e40d01c4a895b3b65f))
* set stubbing property ([b9e5edb](https://github.com/wearefrank/haalcentraal-connector/commit/b9e5edbbd9889e71627cc73386f9e83c6dd1dfc0))

### 🔁 Continuous Integration

* add automated Larva tests ([4ff7dda](https://github.com/wearefrank/haalcentraal-connector/commit/4ff7dda6503c10c76b4c91fba12e4026c5705cb5))

## [1.15.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.3...v1.15.4) (2025-01-17)

### 🐛 Bug Fixes

* bsn update ([f623c3f](https://github.com/wearefrank/haalcentraal-connector/commit/f623c3fb49101286c6be1b3893ecf168ab7aebbc))
* update the larva scenarios ([8031217](https://github.com/wearefrank/haalcentraal-connector/commit/803121792dbc59173f145a7ed4a6edca996f7679))

## [1.15.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.2...v1.15.3) (2025-01-17)

### 🐛 Bug Fixes

* small things ([95be498](https://github.com/wearefrank/haalcentraal-connector/commit/95be498e79089b19f8b48285d74515fedcbf747c))

## [1.15.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.1...v1.15.2) (2025-01-17)

### 🐛 Bug Fixes

* missing part added ([de7d0f0](https://github.com/wearefrank/haalcentraal-connector/commit/de7d0f0c667232f919295e8d97d97934fb450a9c))
* xsl bug ([bda2018](https://github.com/wearefrank/haalcentraal-connector/commit/bda2018518733f401522d84a85f4bebff492658b))

## [1.15.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.15.0...v1.15.1) (2025-01-17)

### 🐛 Bug Fixes

* log deletion of expired records to info ([9d92152](https://github.com/wearefrank/haalcentraal-connector/commit/9d92152f9046e525965518dd6e328f86297729c8))

## [1.15.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.14.3...v1.15.0) (2025-01-16)

### 🍕 Features

* new columns ([c05f473](https://github.com/wearefrank/haalcentraal-connector/commit/c05f473fa684d7893f3e4315414ed8bc50435ac3))

### 🐛 Bug Fixes

* tests for subscription management ([7d961b0](https://github.com/wearefrank/haalcentraal-connector/commit/7d961b0f47c41b207f50a06362d9868043939c47))

## [1.14.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.14.2...v1.14.3) (2025-01-16)

### 🐛 Bug Fixes

* remove personen insert ([86279e4](https://github.com/wearefrank/haalcentraal-connector/commit/86279e4a974642b57467c1f04951f823ba1acd5f))

## [1.14.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.14.1...v1.14.2) (2025-01-15)

### 🐛 Bug Fixes

* pull latest version for local development ([cd0ee91](https://github.com/wearefrank/haalcentraal-connector/commit/cd0ee91bf3b7a6f6f3b67492cb39d87ed1351368))

## [1.14.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.14.0...v1.14.1) (2025-01-15)

### 🐛 Bug Fixes

* return defaultValue when no match is found in ladybug ([443dc4b](https://github.com/wearefrank/haalcentraal-connector/commit/443dc4b769cfe6fee326b680b66b1effaa80b29a))

## [1.14.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.6...v1.14.0) (2025-01-14)

### 🍕 Features

* configurabel settings for autorized apps per field ([9814de5](https://github.com/wearefrank/haalcentraal-connector/commit/9814de55b1e4b0eabcd2e781ee81b3592f206c87))

## [1.13.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.5...v1.13.6) (2025-01-14)

### 🐛 Bug Fixes

* original ([e6ed005](https://github.com/wearefrank/haalcentraal-connector/commit/e6ed005e9d6b9aa7ba7da84d8aff1103b4764d1b))

## [1.13.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.4...v1.13.5) (2025-01-14)

### 🐛 Bug Fixes

* adapter fixed when input json is passed as string ([c91000c](https://github.com/wearefrank/haalcentraal-connector/commit/c91000c5575eb7e61b708b0fe7f0873d81b46a63))
* larva scenario output ([77f93ab](https://github.com/wearefrank/haalcentraal-connector/commit/77f93abe725643df502190d58ddf6263e38637cb))
* Merge pull request [#87](https://github.com/wearefrank/haalcentraal-connector/issues/87) from wearefrank/subscription-larva-tests ([986e1f4](https://github.com/wearefrank/haalcentraal-connector/commit/986e1f406d986fba79185bf5addc7a665be88903))

### ✅ Tests

* sync adapter ([991e46a](https://github.com/wearefrank/haalcentraal-connector/commit/991e46a57b0e78103a4ae00c449d9152c5b0f4a8))

## [1.13.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.3...v1.13.4) (2025-01-13)

### 🐛 Bug Fixes

* return 400 when afnemers indicatie has no bsn ([0aad08d](https://github.com/wearefrank/haalcentraal-connector/commit/0aad08df3653393341f4fa0a5b97f2f72d55c07a))

## [1.13.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.2...v1.13.3) (2025-01-13)

### 🐛 Bug Fixes

* make sure errors don't show as success in ladybug ([636d5f6](https://github.com/wearefrank/haalcentraal-connector/commit/636d5f6ea78522e72b83f02c2570ab576d300d38))

## [1.13.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.1...v1.13.2) (2025-01-13)

### 🐛 Bug Fixes

* revert xpath changes ([00b355f](https://github.com/wearefrank/haalcentraal-connector/commit/00b355fac903e6eb665615b874b35aa2998f2dff))

## [1.13.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.13.0...v1.13.1) (2025-01-13)

### 🐛 Bug Fixes

* small changes ([39b21a5](https://github.com/wearefrank/haalcentraal-connector/commit/39b21a57e6d3dd49f9da9d210391d70a44e037e7))

## [1.13.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.12.1...v1.13.0) (2025-01-13)

### 🍕 Features

* add processing of subscription action shadow messages ([47ec119](https://github.com/wearefrank/haalcentraal-connector/commit/47ec1196a459e16ad452906c5fa147b67bc14c5f))

### 🐛 Bug Fixes

* shadow message actions ([82a5be1](https://github.com/wearefrank/haalcentraal-connector/commit/82a5be1595c4bac1c5f3f74094f4bb4e1f49e055))
* simplify subscription actions stuff ([9b5e953](https://github.com/wearefrank/haalcentraal-connector/commit/9b5e953d61174b70c87b563c524a32be308fdce4))
* xmlIfPipe > XmlSwitchPipe ([05017b3](https://github.com/wearefrank/haalcentraal-connector/commit/05017b3b36789edab010490cacbe55b2c7efaa00))

## [1.12.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.12.0...v1.12.1) (2025-01-09)

### 🐛 Bug Fixes

* ladybug report delete query ([b4a51b8](https://github.com/wearefrank/haalcentraal-connector/commit/b4a51b8b580a6a414ce550e9bf7c31027c3edef7))

## [1.12.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.12...v1.12.0) (2025-01-09)

### 🍕 Features

* Merge custom max retention period for ladybug reports and pattern matching fix ([6037c08](https://github.com/wearefrank/haalcentraal-connector/commit/6037c083a5cd2c8cfd0205d3441d51724a74a6a3))

## [1.11.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.11...v1.11.12) (2025-01-08)

### 🐛 Bug Fixes

* remove soapBody ([69159de](https://github.com/wearefrank/haalcentraal-connector/commit/69159de65d3fd928f1ab8a90bb5afcf0bbfc0b77))

## [1.11.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.10...v1.11.11) (2025-01-08)

### 🐛 Bug Fixes

* mapping update ([c100f1a](https://github.com/wearefrank/haalcentraal-connector/commit/c100f1a9e283386e8af463a507619335ac5bb67d))

## [1.11.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.9...v1.11.10) (2025-01-06)

### 🐛 Bug Fixes

* remove 'alreadyExists' section from computeSubscriptionStates.xsl to improve performance ([087463c](https://github.com/wearefrank/haalcentraal-connector/commit/087463c03f1f9b055b879bb4375329005af07f8c))

## [1.11.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.8...v1.11.9) (2025-01-03)

### 🐛 Bug Fixes

* look for inp.bsn tag in incoming message to fix missing bsn ([3f5210f](https://github.com/wearefrank/haalcentraal-connector/commit/3f5210f53853a3a740a9ae92c5bfdc7e600ec4c3))
* multiple nationaliteiten ([7073ed9](https://github.com/wearefrank/haalcentraal-connector/commit/7073ed924509c8d260cb4a8c5d169a2028fe9b9f))

## [1.11.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.7...v1.11.8) (2025-01-03)

### 🐛 Bug Fixes

* missing value ([2f12487](https://github.com/wearefrank/haalcentraal-connector/commit/2f12487ca7f91f3baa7bb33d6af9b0ee36116676))

## [1.11.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.6...v1.11.7) (2025-01-02)

### 🐛 Bug Fixes

* no personen informatie ([5fc1f0e](https://github.com/wearefrank/haalcentraal-connector/commit/5fc1f0efc0d4ddbfb4c5d3ba9623b76c63233012))
* return 4xx error ([11ecae2](https://github.com/wearefrank/haalcentraal-connector/commit/11ecae297aaaf201cc340d48834b1ce87eb715c4))

## [1.11.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.5...v1.11.6) (2024-12-31)

### 🐛 Bug Fixes

* modify column Bsn ([77a222c](https://github.com/wearefrank/haalcentraal-connector/commit/77a222cbec6fd3bef09e4c08ea3911c3b610f399))

## [1.11.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.4...v1.11.5) (2024-12-31)

### 🐛 Bug Fixes

* npsLk01 mapping ([d84157e](https://github.com/wearefrank/haalcentraal-connector/commit/d84157e27d3eff27e68f9b4ea3e84405194d88ab))

## [1.11.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.3...v1.11.4) (2024-12-20)

### 🐛 Bug Fixes

* remove the line ([7fc3c6e](https://github.com/wearefrank/haalcentraal-connector/commit/7fc3c6e93a21f753f09bddab1bb8e4a4bb11804e))

## [1.11.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.2...v1.11.3) (2024-12-20)

### 🐛 Bug Fixes

* add changeSet ([c574e5d](https://github.com/wearefrank/haalcentraal-connector/commit/c574e5dd65e72abb6111ef47583edc70ca66a792))
* ladybug BSN column ([cf288d6](https://github.com/wearefrank/haalcentraal-connector/commit/cf288d63fdb7bea56581eec3f9384a1937d37a42))

## [1.11.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.1...v1.11.2) (2024-12-20)

### ⏩ Reverts

* Revert "feat: add ladybug column BSN" ([2650656](https://github.com/wearefrank/haalcentraal-connector/commit/26506563f77b6f00c381353b6bed9dd9280c14a0))

## [1.11.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.11.0...v1.11.1) (2024-12-20)

### 🐛 Bug Fixes

* handle person not found ([a00d715](https://github.com/wearefrank/haalcentraal-connector/commit/a00d7154b2cd4cb2b02004a8285797424ce163ee))

### ⏩ Reverts

* Revert "feat: add ladybug column to database" ([501dd0f](https://github.com/wearefrank/haalcentraal-connector/commit/501dd0fe2fbcee91714dbdbbe268357727739f35))

## [1.11.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.16...v1.11.0) (2024-12-20)

### 🍕 Features

* add ladybug column BSN ([030fbcf](https://github.com/wearefrank/haalcentraal-connector/commit/030fbcfa0329dc8d4d46801009b20e15114803c0))
* add ladybug column to database ([88927b0](https://github.com/wearefrank/haalcentraal-connector/commit/88927b068bc50e3eb92fa028127cc5e11f179ec6))

### 🐛 Bug Fixes

* comment gemeenteVanInschrijving ([4270482](https://github.com/wearefrank/haalcentraal-connector/commit/4270482211d13f193fbb36488e13213164706c0f))

## [1.10.16](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.15...v1.10.16) (2024-12-19)

### 🐛 Bug Fixes

* prevent subscriptions to non-existant appids ([287c9b4](https://github.com/wearefrank/haalcentraal-connector/commit/287c9b44a128586ff73ace6dd4239a3c95c8676b))

### 🧑‍💻 Code Refactoring

* Merge pull request [#78](https://github.com/wearefrank/haalcentraal-connector/issues/78) from wearefrank/refactor-app-id ([1d9ce00](https://github.com/wearefrank/haalcentraal-connector/commit/1d9ce000ed7e9ca4e1fc8e34716f142c0b2f20a1))

## [1.10.15](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.14...v1.10.15) (2024-12-18)

### 🐛 Bug Fixes

* swap content of jsonnet files ([2d4dc5e](https://github.com/wearefrank/haalcentraal-connector/commit/2d4dc5efbd18317087bd591c197dd991dcd2ce52))

## [1.10.14](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.13...v1.10.14) (2024-12-18)

### 🐛 Bug Fixes

* check type before parsing ([8d4fbb6](https://github.com/wearefrank/haalcentraal-connector/commit/8d4fbb6d63027a84b420bbf9683b910e41a11ec8))

## [1.10.13](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.12...v1.10.13) (2024-12-18)

### 🐛 Bug Fixes

* parse json before extracting ([023c090](https://github.com/wearefrank/haalcentraal-connector/commit/023c090be282eb90628f29babb1a5d5bf6ee518f))

## [1.10.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.11...v1.10.12) (2024-12-17)

### 🐛 Bug Fixes

* make updateToken use authAlias ([e0e9671](https://github.com/wearefrank/haalcentraal-connector/commit/e0e967162d1a2a407fd8599fa3def76ea639695a))

## [1.10.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.10...v1.10.11) (2024-12-16)

### 🐛 Bug Fixes

* larva tests ([af74c0e](https://github.com/wearefrank/haalcentraal-connector/commit/af74c0e77ca1a4dda640c2b68b28d2fc0441988d))

## [1.10.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.9...v1.10.10) (2024-12-13)

### 🐛 Bug Fixes

* Convert callback message to Lk01 ([9d7c7e3](https://github.com/wearefrank/haalcentraal-connector/commit/9d7c7e3ac6090efae0576285c1747a744ae000d1))

## [1.10.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.8...v1.10.9) (2024-12-13)

### 🐛 Bug Fixes

* bsn types ([46df067](https://github.com/wearefrank/haalcentraal-connector/commit/46df0678f6feac674bbb3e05ac8af2717657128f))

## [1.10.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.7...v1.10.8) (2024-12-12)

### 🐛 Bug Fixes

* bulkimporttasks ([71f181a](https://github.com/wearefrank/haalcentraal-connector/commit/71f181aea65da7b18f4b0aa7a633555e1f1903ed))

## [1.10.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.6...v1.10.7) (2024-12-12)

### 🐛 Bug Fixes

* optimize ([4c2754a](https://github.com/wearefrank/haalcentraal-connector/commit/4c2754a31c48c8dc1607896268f948b63387e71d))

## [1.10.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.5...v1.10.6) (2024-12-12)

### 🐛 Bug Fixes

* 2 small issues ([fe4e79e](https://github.com/wearefrank/haalcentraal-connector/commit/fe4e79e41a082a712ab881095c62581ef4856e77))

## [1.10.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.4...v1.10.5) (2024-12-12)

### 🐛 Bug Fixes

* return response as JSON type ([3dad126](https://github.com/wearefrank/haalcentraal-connector/commit/3dad126757502e4cc6cae97f90a005cce311965c))

## [1.10.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.3...v1.10.4) (2024-12-12)

### 🐛 Bug Fixes

* updateTokenScheduler so it runs every 9 minutes regardless of the hour ([121a640](https://github.com/wearefrank/haalcentraal-connector/commit/121a640ccb1c6317db33161a838396e4385f3616))

## [1.10.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.2...v1.10.3) (2024-12-12)

### 🐛 Bug Fixes

* remove autoincrement on bulkimporttasks.task_id ([5c42a1d](https://github.com/wearefrank/haalcentraal-connector/commit/5c42a1d1d907c69f4cca8132b33c61e60f9662cc))

## [1.10.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.1...v1.10.2) (2024-12-12)

### 🐛 Bug Fixes

* new release ([d94154a](https://github.com/wearefrank/haalcentraal-connector/commit/d94154a5a346473448dd3bfdb91ec18a3171a05d))

## [1.10.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.10.0...v1.10.1) (2024-12-12)

### 🐛 Bug Fixes

* XmlIfPipe>IfPipe and fix bulk import flow ([5573c47](https://github.com/wearefrank/haalcentraal-connector/commit/5573c476303331f062bafbee72d651c0aae89c21))

## [1.10.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.26...v1.10.0) (2024-12-12)

### 🍕 Features

* update the mapping ([6403b66](https://github.com/wearefrank/haalcentraal-connector/commit/6403b663480e754248404697c2c3d92c890160d8))

### 🐛 Bug Fixes

* small issues in json2stuf.xsl ([0dc29e5](https://github.com/wearefrank/haalcentraal-connector/commit/0dc29e5538be14e36d65b949feae4bf328928c14))

### 🧑‍💻 Code Refactoring

* progress toward nice xsl ([3b5882b](https://github.com/wearefrank/haalcentraal-connector/commit/3b5882bcd93919aae10fcf77c86d6bccd1d38fcc))

## [1.9.26](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.25...v1.9.26) (2024-12-12)

### 🐛 Bug Fixes

* rename double named pipe ([967cab3](https://github.com/wearefrank/haalcentraal-connector/commit/967cab307f97315e9feb03c971e9beea279f62aa))

## [1.9.25](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.24...v1.9.25) (2024-12-11)

### 🐛 Bug Fixes

* double forward name "400" ([2f0691c](https://github.com/wearefrank/haalcentraal-connector/commit/2f0691cdba50821421e9765aecef0129e55e5e25))

## [1.9.24](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.23...v1.9.24) (2024-12-11)

### 🐛 Bug Fixes

* forward path to new pipename ([8c21aa4](https://github.com/wearefrank/haalcentraal-connector/commit/8c21aa4d762d2aa08c34375f7f12e4e638f086df))
* Merge pull request [#74](https://github.com/wearefrank/haalcentraal-connector/issues/74) from wearefrank/change-bsn-column-to-varchar ([9fc6c42](https://github.com/wearefrank/haalcentraal-connector/commit/9fc6c426fae6787b8e1e98d542dbf3e9ce3b9342))
* update bsn to TEXT to prevent loss of data ([e70b7b5](https://github.com/wearefrank/haalcentraal-connector/commit/e70b7b588b371793798c4c9376ae969f185b4ea1))

## [1.9.23](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.22...v1.9.23) (2024-12-11)

### 🐛 Bug Fixes

* return error message ([27ec846](https://github.com/wearefrank/haalcentraal-connector/commit/27ec8464f6bddb73f4ac75df9708268868ed29ae))

## [1.9.22](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.21...v1.9.22) (2024-12-11)

### 🐛 Bug Fixes

* ExpiryFlow output message ([05058e1](https://github.com/wearefrank/haalcentraal-connector/commit/05058e15f62848e062566037e4fcc4c2cdd91de7))

## [1.9.21](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.20...v1.9.21) (2024-12-11)

### 🐛 Bug Fixes

* catch other status codes ([1cf6967](https://github.com/wearefrank/haalcentraal-connector/commit/1cf69672ab56f60f8da4c31a0a4bc7cf3d8788ba))

## [1.9.20](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.19...v1.9.20) (2024-12-11)

### 🐛 Bug Fixes

* add 400 forward ([99c3d3f](https://github.com/wearefrank/haalcentraal-connector/commit/99c3d3fcf79ec93d6d94ab0c89bb1018dcd3665d))

## [1.9.19](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.18...v1.9.19) (2024-12-11)

### 🐛 Bug Fixes

* define exception forward ([8c5f118](https://github.com/wearefrank/haalcentraal-connector/commit/8c5f118119b90cda27a01d882d7c687aa94b50ca))

## [1.9.18](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.17...v1.9.18) (2024-12-10)

### 🐛 Bug Fixes

* bump ([3e6af0e](https://github.com/wearefrank/haalcentraal-connector/commit/3e6af0ed519e8a427a5a35f7979c66ebe5735f2a))

## [1.9.17](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.16...v1.9.17) (2024-12-10)

### 🐛 Bug Fixes

* outway stuff ([3e7c3ce](https://github.com/wearefrank/haalcentraal-connector/commit/3e7c3ce44ec4f281a5a2160f8e597ba07bae53b9))

## [1.9.16](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.15...v1.9.16) (2024-12-10)

### 🐛 Bug Fixes

* moved forward ([3c0bd8f](https://github.com/wearefrank/haalcentraal-connector/commit/3c0bd8f53c4658a869496d7c6082c7fe42573d57))

## [1.9.15](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.14...v1.9.15) (2024-12-10)

### 🐛 Bug Fixes

* Merge pull request [#72](https://github.com/wearefrank/haalcentraal-connector/issues/72) from wearefrank/shadow-display ([c70ec1d](https://github.com/wearefrank/haalcentraal-connector/commit/c70ec1d8630533e84cd2ad3913db85092b983fd1))
* return error when maxRetries exceeded ([b6198e8](https://github.com/wearefrank/haalcentraal-connector/commit/b6198e8a581a8e0d2d726abd41cae24771833d7c))

## [1.9.14](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.13...v1.9.14) (2024-12-10)

### 🐛 Bug Fixes

* bump ([357e3cc](https://github.com/wearefrank/haalcentraal-connector/commit/357e3cc3345d3dc3a7e887c24e7e514d41d59953))

## [1.9.13](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.12...v1.9.13) (2024-12-09)

### 🐛 Bug Fixes

* add header to the tests ([aff4d86](https://github.com/wearefrank/haalcentraal-connector/commit/aff4d8607734c80288b1ea36608f0747f67642ad))

## [1.9.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.11...v1.9.12) (2024-12-05)

### 🧑‍💻 Code Refactoring

* add keystore properties ([1a70586](https://github.com/wearefrank/haalcentraal-connector/commit/1a705865c18306e636c7a7325f6ab7be3b3aa51e))
* remove selfsignedcertificates property ([2f659f8](https://github.com/wearefrank/haalcentraal-connector/commit/2f659f8aee43c583988da2787484d45a6ad14607))

## [1.9.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.10...v1.9.11) (2024-12-05)

### 🐛 Bug Fixes

* receiver has no listener when inactive ([b58fd52](https://github.com/wearefrank/haalcentraal-connector/commit/b58fd52a89310ecc9345d15185966ebc8128ecd9))

## [1.9.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.9...v1.9.10) (2024-12-05)

### 🐛 Bug Fixes

* ca cert aliases ([f2bdbe9](https://github.com/wearefrank/haalcentraal-connector/commit/f2bdbe9bd511ae855cd1e0fd4961fcbf7a3fcbf3))
* change keystore location in keytool command ([bc9b252](https://github.com/wearefrank/haalcentraal-connector/commit/bc9b25253356306aa13b67536bc4a2d4435f3fe8))
* don't use entrypoint.sh ([b551310](https://github.com/wearefrank/haalcentraal-connector/commit/b5513102988c3ae8b499bb036b40c2ac26b2a60b))
* try to use keytool to import ca's into java truststore ([0a934dc](https://github.com/wearefrank/haalcentraal-connector/commit/0a934dc98a4c9cf7d82ef58f08bc546e1039f05b))

## [1.9.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.8...v1.9.9) (2024-12-04)

### 🐛 Bug Fixes

* update exit flow ([74e2957](https://github.com/wearefrank/haalcentraal-connector/commit/74e2957ef60d0c6ed95ec28640095e67ef0f51ff))

### 🧑‍💻 Code Refactoring

* add manual retry for Testing purposes ([cedf109](https://github.com/wearefrank/haalcentraal-connector/commit/cedf109547901e3ee56e33d285ebddd7311ddbe9))
* give as output the task_id ([328e9c8](https://github.com/wearefrank/haalcentraal-connector/commit/328e9c8d97474887effa13e02e338a14d5efa81c))
* mockserver url ([e2bc40f](https://github.com/wearefrank/haalcentraal-connector/commit/e2bc40f4cd41dd1ffa6c2b837b5f8bdaed10ae0c))
* return status for testing purpose ([184f9e7](https://github.com/wearefrank/haalcentraal-connector/commit/184f9e7e18dd4741da19d6eada119d5c6e6d0a2b))

### ✅ Tests

* add manual retry tests and ([f4b0062](https://github.com/wearefrank/haalcentraal-connector/commit/f4b0062fc43f5d7de6796a0fbea71e706a624b9b))

## [1.9.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.7...v1.9.8) (2024-12-03)

### 🐛 Bug Fixes

* try true full chain ([78134b4](https://github.com/wearefrank/haalcentraal-connector/commit/78134b41fb439ad4dd7c4cce68704e82ff66eb80))

## [1.9.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.6...v1.9.7) (2024-12-03)

### 🐛 Bug Fixes

* try with entire chain ([99d613d](https://github.com/wearefrank/haalcentraal-connector/commit/99d613d7d31c061d738e3bbc2ac30e080d645b4d))

## [1.9.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.5...v1.9.6) (2024-12-03)

### 🐛 Bug Fixes

* try again with staat der nederlanden root ca ([8d3204a](https://github.com/wearefrank/haalcentraal-connector/commit/8d3204a0c3daec1608f9292327661f44327941da))

## [1.9.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.4...v1.9.5) (2024-12-03)

### 🐛 Bug Fixes

* cast message for shadow inserter ([a7d1a3f](https://github.com/wearefrank/haalcentraal-connector/commit/a7d1a3f9c356b18a1b641050acfadcef80aeeba1))

## [1.9.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.3...v1.9.4) (2024-12-03)

### 🐛 Bug Fixes

* trigger deploy ([253c72f](https://github.com/wearefrank/haalcentraal-connector/commit/253c72fa035bd02bdb56086d6104ea561a20fb1e))

## [1.9.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.2...v1.9.3) (2024-12-02)

### 🐛 Bug Fixes

* trigger deploy ([a18ef06](https://github.com/wearefrank/haalcentraal-connector/commit/a18ef06da493ca2f5bfb259915a49a7a7458b88b))

## [1.9.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.1...v1.9.2) (2024-12-02)

### 🐛 Bug Fixes

* try changing ca cer to pem ([6fde59b](https://github.com/wearefrank/haalcentraal-connector/commit/6fde59b28b980db4eb2b42446a34b13da69c2a52))

## [1.9.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.9.0...v1.9.1) (2024-12-02)

### 🐛 Bug Fixes

* do chmod as root user ([f824e50](https://github.com/wearefrank/haalcentraal-connector/commit/f824e50bcb9c26b18fbe38fa05b5b1d7ac55827b))
* remove chmod ([02a37d1](https://github.com/wearefrank/haalcentraal-connector/commit/02a37d1cb2f68dbc4a0b2ab66ddab97a7a7eedb9))
* trigger release ([4473210](https://github.com/wearefrank/haalcentraal-connector/commit/4473210dab3a56f0789e3b253b4cbf960c734a32))

## [1.9.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.31...v1.9.0) (2024-12-02)

### 🍕 Features

* Compare rows from the shadow database ([6195b63](https://github.com/wearefrank/haalcentraal-connector/commit/6195b633666fcdcdb3ab667d1b0d3fad6f66e39b))

### 🐛 Bug Fixes

* upgrade stylesheet version to 2.0 ([f2b61fc](https://github.com/wearefrank/haalcentraal-connector/commit/f2b61fc72cfda668a60c7af3497259860be4b770))

## [1.8.31](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.30...v1.8.31) (2024-11-29)

### 🐛 Bug Fixes

* javalistener reference ([e75be53](https://github.com/wearefrank/haalcentraal-connector/commit/e75be53c96575af7e55d7a8aa6d7ecd1db959970))

## [1.8.30](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.29...v1.8.30) (2024-11-28)

### 🐛 Bug Fixes

* my dumbass mistake ([427af1e](https://github.com/wearefrank/haalcentraal-connector/commit/427af1e81c2e0e6821f9cf8b18c7e13b4802cdbb))

## [1.8.29](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.28...v1.8.29) (2024-11-28)

### 🐛 Bug Fixes

* infinite looping in pb outway ([01a8d95](https://github.com/wearefrank/haalcentraal-connector/commit/01a8d95cd813c9c81a2227cb96babe0ac2e20515))

## [1.8.28](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.27...v1.8.28) (2024-11-28)

### 🐛 Bug Fixes

* trigger release ([8707861](https://github.com/wearefrank/haalcentraal-connector/commit/870786104caf0e24b81af424f28b1bb6c3d85f19))

## [1.8.27](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.26...v1.8.27) (2024-11-27)

### 🐛 Bug Fixes

* move HC BRP url from source code to yaml ([cdf3373](https://github.com/wearefrank/haalcentraal-connector/commit/cdf337333d15f7711670b266c0ff0c6c18761155))

## [1.8.26](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.25...v1.8.26) (2024-11-27)

### 🐛 Bug Fixes

* token expiry flow ([09e64e7](https://github.com/wearefrank/haalcentraal-connector/commit/09e64e7a9c5c4f4e586fdb4bb514a8969351419e))

## [1.8.25](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.24...v1.8.25) (2024-11-26)

### 🐛 Bug Fixes

* token expiry flow ([fcb8d77](https://github.com/wearefrank/haalcentraal-connector/commit/fcb8d77b85f4b4f6741496d279e4dde70bb8960c))

## [1.8.24](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.23...v1.8.24) (2024-11-26)

### 🐛 Bug Fixes

* loop prevention in pbOutway ([1efc569](https://github.com/wearefrank/haalcentraal-connector/commit/1efc56902fce98faef8e4b247db7421dd5b9cd91))

## [1.8.23](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.22...v1.8.23) (2024-11-26)

### 🐛 Bug Fixes

* loop prevention in pbOutway ([c45c0ba](https://github.com/wearefrank/haalcentraal-connector/commit/c45c0baf0a722f64aaf90c8ce2f37e8c48d0369c))

## [1.8.22](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.21...v1.8.22) (2024-11-26)

### 🐛 Bug Fixes

* loop prevention in pbOutway ([ef4bd3b](https://github.com/wearefrank/haalcentraal-connector/commit/ef4bd3b2ef21e80aeb72e22bf1790373f6b68e45))

## [1.8.21](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.20...v1.8.21) (2024-11-26)

### 🐛 Bug Fixes

* cleanup SynchronizePersoon pipeline ([54af4de](https://github.com/wearefrank/haalcentraal-connector/commit/54af4de054307bce524c3fe8c5dce0656dc58290))

## [1.8.20](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.19...v1.8.20) (2024-11-26)

### 🐛 Bug Fixes

* enable allowSelfSignedCertificates for now ([37a8aa2](https://github.com/wearefrank/haalcentraal-connector/commit/37a8aa2e194791c39805aba0450b1ea62ecf3716))

## [1.8.19](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.18...v1.8.19) (2024-11-25)

### 🐛 Bug Fixes

* token expiry flow ([9569331](https://github.com/wearefrank/haalcentraal-connector/commit/9569331866a650432dfdc48ea52aaa53aba28309))

## [1.8.18](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.17...v1.8.18) (2024-11-21)

### 🐛 Bug Fixes

* try changeing truststore to keystore properties ([bc348f9](https://github.com/wearefrank/haalcentraal-connector/commit/bc348f9c3778ea11bf715a604cf196c6d6b04bf3))

## [1.8.17](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.16...v1.8.17) (2024-11-21)

### 🐛 Bug Fixes

* remove allowSelfSignedCertificates again ([e04a2a0](https://github.com/wearefrank/haalcentraal-connector/commit/e04a2a0d0e84be898f8dd0f2b61f3e72f5366c44))

## [1.8.16](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.15...v1.8.16) (2024-11-21)

### 🐛 Bug Fixes

* synchronizepersoon ([0ed7c7e](https://github.com/wearefrank/haalcentraal-connector/commit/0ed7c7e42107aa5aeec6962406510c59f532ffb0))

## [1.8.15](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.14...v1.8.15) (2024-11-21)

### 🐛 Bug Fixes

* Subscription timing ([7393c1c](https://github.com/wearefrank/haalcentraal-connector/commit/7393c1cb6e498099ebdeaf813b25766533f8d7c8))

## [1.8.14](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.13...v1.8.14) (2024-11-21)

### 🐛 Bug Fixes

* trigger release ([91ed028](https://github.com/wearefrank/haalcentraal-connector/commit/91ed0286e5fc1f07cc45b93a72e68bb3beb9b793))

## [1.8.13](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.12...v1.8.13) (2024-11-21)

### 🐛 Bug Fixes

* Remove unused pipe ([5485e68](https://github.com/wearefrank/haalcentraal-connector/commit/5485e6869ed210b9a27708f1fe55658b6d6dbbe1))

## [1.8.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.11...v1.8.12) (2024-11-20)

### 🐛 Bug Fixes

* add truststore reference to remove allowSelfSignedCertificates=true ([bc9c51f](https://github.com/wearefrank/haalcentraal-connector/commit/bc9c51fab8f2a62a4e264f707f3c110d3a2decb0))

## [1.8.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.10...v1.8.11) (2024-11-20)

### 🐛 Bug Fixes

* haalcentraal api url ([c5b86db](https://github.com/wearefrank/haalcentraal-connector/commit/c5b86dbf581c0cbde459f9ea914009fbd2832e84))

## [1.8.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.9...v1.8.10) (2024-11-20)

### 🐛 Bug Fixes

* Authorization header in api call ([99b0cfa](https://github.com/wearefrank/haalcentraal-connector/commit/99b0cfa103c3a29fa8ce6912d627cbd0afc9681c))

## [1.8.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.8...v1.8.9) (2024-11-20)

### 🐛 Bug Fixes

* trigger release ([03c30fc](https://github.com/wearefrank/haalcentraal-connector/commit/03c30fc480f053f4525aa4b984480772d8ed0e9c))

## [1.8.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.7...v1.8.8) (2024-11-19)

### 🐛 Bug Fixes

* allow self signed certs in hc sender ([a81ef21](https://github.com/wearefrank/haalcentraal-connector/commit/a81ef21cf9f8e7ffc602431942c5501cfcf3f907))

## [1.8.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.6...v1.8.7) (2024-11-19)

### 🐛 Bug Fixes

* add keystore pass and alias ([229b6db](https://github.com/wearefrank/haalcentraal-connector/commit/229b6db33f4623abc344df44c09befe20a7d3c09))

## [1.8.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.5...v1.8.6) (2024-11-19)

### 🐛 Bug Fixes

* trigger release ([4d86758](https://github.com/wearefrank/haalcentraal-connector/commit/4d867587ef5881e4fb1689f9b4a4eaca5a945a94))

## [1.8.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.4...v1.8.5) (2024-11-19)

### 🐛 Bug Fixes

* change keystore type to pkcs12 hack ([98b9424](https://github.com/wearefrank/haalcentraal-connector/commit/98b94247a1f2fadd926459a885e9945cafdffabb))

## [1.8.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.3...v1.8.4) (2024-11-19)

### 🐛 Bug Fixes

* add algoritm with hopes and prayers ([19ac87d](https://github.com/wearefrank/haalcentraal-connector/commit/19ac87dda64ced77098a6589f227bd35dfa51845))

## [1.8.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.2...v1.8.3) (2024-11-19)

### 🐛 Bug Fixes

* pipe order sub management system ([1acf773](https://github.com/wearefrank/haalcentraal-connector/commit/1acf77357b5ab544ca4d270ff0a8a11d3edd434a))

## [1.8.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.1...v1.8.2) (2024-11-19)

### 🐛 Bug Fixes

* tablelistener attribute ([2a4e1db](https://github.com/wearefrank/haalcentraal-connector/commit/2a4e1db17a56d9a9650bf1fb4481ea3907c762f3))

## [1.8.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.8.0...v1.8.1) (2024-11-19)

### 🐛 Bug Fixes

* add keystore reference to haalcentraal sender ([d1b8fd3](https://github.com/wearefrank/haalcentraal-connector/commit/d1b8fd3d28683d52fd39fcdb9fc2cca870ffccf1))

## [1.8.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.31...v1.8.0) (2024-11-18)

### 🍕 Features

* Retry mechanism ([ebe3d09](https://github.com/wearefrank/haalcentraal-connector/commit/ebe3d097107a5e02791ffc9b96be193136bbfbd2))
* synchronization retry mechanism ([5afb68b](https://github.com/wearefrank/haalcentraal-connector/commit/5afb68bbd058e43fbac9750b2c5b533b11d961df))

## [1.7.31](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.30...v1.7.31) (2024-11-18)

### 🐛 Bug Fixes

* trigger release ([799ff55](https://github.com/wearefrank/haalcentraal-connector/commit/799ff55643206de010917182192074e8f16e3978))

## [1.7.30](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.29...v1.7.30) (2024-11-14)

### 🐛 Bug Fixes

* temporarily allow allowSelfSignedCertificates for getPersoonOutway sender ([52714e0](https://github.com/wearefrank/haalcentraal-connector/commit/52714e0929f59f34488e82202cc7393be07f57c7))

## [1.7.29](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.28...v1.7.29) (2024-11-14)

### 🐛 Bug Fixes

* make sure token write overrides old token file ([f6951e3](https://github.com/wearefrank/haalcentraal-connector/commit/f6951e335d76c9b5913754115672acc1329cfa63))

## [1.7.28](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.27...v1.7.28) (2024-11-14)

### 🐛 Bug Fixes

* token response validator ([e5f78bf](https://github.com/wearefrank/haalcentraal-connector/commit/e5f78bf61aa5740bc8d472073f4221b80c37589b))

## [1.7.27](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.26...v1.7.27) (2024-11-13)

### 🐛 Bug Fixes

* trigger release ([50f70ad](https://github.com/wearefrank/haalcentraal-connector/commit/50f70ad123d05af9b46fc12aa50f3dcdbcc1d9f5))

## [1.7.26](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.25...v1.7.26) (2024-11-13)

### 🐛 Bug Fixes

* set allowSelfSignedCertificates to true for GetToken ([0f057ab](https://github.com/wearefrank/haalcentraal-connector/commit/0f057ab13fdff0ddefc9f03af8b626f4f147d17c))

## [1.7.25](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.24...v1.7.25) (2024-11-13)

### 🧑‍💻 Code Refactoring

* add order by for more robustness ([5f59bab](https://github.com/wearefrank/haalcentraal-connector/commit/5f59bab5d72814b43c199b78d2799e2ba10843a6))

## [1.7.24](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.23...v1.7.24) (2024-11-13)

### 🧑‍💻 Code Refactoring

* filter on key === 'type' ([74609e4](https://github.com/wearefrank/haalcentraal-connector/commit/74609e47d82fef9722f46bd346fd3d2df55c1125))

## [1.7.23](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.22...v1.7.23) (2024-11-13)

### 🐛 Bug Fixes

* trigger release ([ea550ba](https://github.com/wearefrank/haalcentraal-connector/commit/ea550bafc573b7d7feab869f938deb94b3bc6aa9))

## [1.7.22](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.21...v1.7.22) (2024-11-13)

### 🐛 Bug Fixes

* trigger release ([61dda60](https://github.com/wearefrank/haalcentraal-connector/commit/61dda60eedbed6a19ea3f6c7ae8de73b2973b407))

## [1.7.21](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.20...v1.7.21) (2024-11-07)

### 🐛 Bug Fixes

* trigger new release ([196ca86](https://github.com/wearefrank/haalcentraal-connector/commit/196ca86dba09d9b14cbab37d001f5b537325129d))

## [1.7.20](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.19...v1.7.20) (2024-11-07)

### 🐛 Bug Fixes

* exception forward ([4fb6491](https://github.com/wearefrank/haalcentraal-connector/commit/4fb64916622e03fb5c737acecbad9ba10d301bce))

## [1.7.19](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.18...v1.7.19) (2024-11-07)

### 🐛 Bug Fixes

* make output of BrpPersonenNotificationReceiver json ([b6d5cd5](https://github.com/wearefrank/haalcentraal-connector/commit/b6d5cd506ccae195c7bdada1295039a8dfc4ed1e))

## [1.7.18](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.17...v1.7.18) (2024-11-05)

### 🧑‍💻 Code Refactoring

* Subscription check for synchronization ([3309a08](https://github.com/wearefrank/haalcentraal-connector/commit/3309a08f3030324649d8847ee6c1c3cf0a0ca215))

## [1.7.17](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.16...v1.7.17) (2024-11-01)

### 🐛 Bug Fixes

* persoon body parse ([7e83a2b](https://github.com/wearefrank/haalcentraal-connector/commit/7e83a2bc1bd62bde0abbae61c35ab045d8749fe7))

## [1.7.16](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.15...v1.7.16) (2024-10-31)

### 🐛 Bug Fixes

* move active attribute to avoid receiver without listener ([90c1cce](https://github.com/wearefrank/haalcentraal-connector/commit/90c1cced63a639509780e85620a362a939ad7a1c))
* move active attribute to avoid receiver without listener. ([be9ed59](https://github.com/wearefrank/haalcentraal-connector/commit/be9ed5907f7b2ad14f47d74a3a14418d3c290dc8))

## [1.7.15](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.14...v1.7.15) (2024-10-30)

### 🐛 Bug Fixes

* update ff version to 8.3.0 in hopes of fixing console issues ([e24c649](https://github.com/wearefrank/haalcentraal-connector/commit/e24c64942a2a0faf45d16efd01e9f974102fa91d))

## [1.7.14](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.13...v1.7.14) (2024-10-30)

### 🐛 Bug Fixes

* switch to stable ff 8.3.1 release until there is a stable 9.x release ([59ddd7d](https://github.com/wearefrank/haalcentraal-connector/commit/59ddd7d18ddd18ecdda3aae867c089f7f514df6c))

## [1.7.13](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.12...v1.7.13) (2024-10-30)

### 🐛 Bug Fixes

* trigger new release ([6793e39](https://github.com/wearefrank/haalcentraal-connector/commit/6793e3955e042d695ff703afca8fad8958e2bdd7))

## [1.7.12](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.11...v1.7.12) (2024-10-24)

### 🧑‍💻 Code Refactoring

* HistoricBSN reformated for itteration ([51e776a](https://github.com/wearefrank/haalcentraal-connector/commit/51e776a06b85da75eab499481c3ab31d03da0997))

## [1.7.11](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.10...v1.7.11) (2024-10-24)

### 🐛 Bug Fixes

* Merge pull request [#52](https://github.com/wearefrank/haalcentraal-connector/issues/52) from wearefrank/oauth ([518e7b9](https://github.com/wearefrank/haalcentraal-connector/commit/518e7b97cd616476c061328f690faaa4ccf0aa54))

## [1.7.10](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.9...v1.7.10) (2024-10-23)

### 🧑‍💻 Code Refactoring

* add active to scheduler ([7d1720d](https://github.com/wearefrank/haalcentraal-connector/commit/7d1720d6e88f03cbfcbc9b9c3054979141eeaf3c))
* change url and headers for testcase 1 and testcase retry ([27562b3](https://github.com/wearefrank/haalcentraal-connector/commit/27562b3b52042bc90dd510491c62fa5bbf9e0e2b))
* error message now keep their error after 3 tries ([b54fb2b](https://github.com/wearefrank/haalcentraal-connector/commit/b54fb2bc23f492aa5db30ab42d514c214b23c7e6))

### ✅ Tests

* retry test case ([31a5a59](https://github.com/wearefrank/haalcentraal-connector/commit/31a5a5948e4c3404c789aa924fe8c74f18006b71))

## [1.7.9](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.8...v1.7.9) (2024-10-23)

### 🧑‍💻 Code Refactoring

* remove unused file ([427e011](https://github.com/wearefrank/haalcentraal-connector/commit/427e0118476d25ac9b62a94816cd67feb4a47ee3))

## [1.7.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.7...v1.7.8) (2024-10-22)

### 🐛 Bug Fixes

* make default datasource jdbc/haalcentraal-connector ([aab8960](https://github.com/wearefrank/haalcentraal-connector/commit/aab8960e5978e96093b2df48a3709c9c4afb82ee))

## [1.7.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.6...v1.7.7) (2024-10-21)

### 🐛 Bug Fixes

* personenRequest.xsl to work without input ([82214aa](https://github.com/wearefrank/haalcentraal-connector/commit/82214aa6c6223ebfa54a4e16e229380b0e8d52cf))
* small problems ([a3641dd](https://github.com/wearefrank/haalcentraal-connector/commit/a3641dd47eb1ab98ce1b379cec277c2c7644fa83))

### 🧑‍💻 Code Refactoring

* brpPersonenUpdate adapter ([6e08a9e](https://github.com/wearefrank/haalcentraal-connector/commit/6e08a9e3b84eca3e808473c77734f4d91f6c7fa6))
* PersonenUpdate into 2 adapters for better reusability ([87b5f19](https://github.com/wearefrank/haalcentraal-connector/commit/87b5f19d731027ffaf513c8cb6b0f1977ee829d5))
* senders using the newly split up adapter ([30e2b1d](https://github.com/wearefrank/haalcentraal-connector/commit/30e2b1dd77b021f5dafa56ffee6776ccb599baed))

## [1.7.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.5...v1.7.6) (2024-10-15)

### 🐛 Bug Fixes

* restore oauth url ([bb207ed](https://github.com/wearefrank/haalcentraal-connector/commit/bb207ede805880ad8b1a374ba100cb279da8f820))

## [1.7.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.4...v1.7.5) (2024-10-15)

### 🐛 Bug Fixes

* Merge pull request [#40](https://github.com/wearefrank/haalcentraal-connector/issues/40) from wearefrank/version-bump ([00e306d](https://github.com/wearefrank/haalcentraal-connector/commit/00e306d873c33f9024cc3cd98e3f23efd136e302))

## [1.7.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.3...v1.7.4) (2024-10-10)

### 🐛 Bug Fixes

* oauth url ([bc4e424](https://github.com/wearefrank/haalcentraal-connector/commit/bc4e42446a8ba1e0b944179dc1a090d6b6b2ca85))

## [1.7.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.2...v1.7.3) (2024-10-10)

### 🐛 Bug Fixes

* temporarily change oauth url to ip ([7e83aab](https://github.com/wearefrank/haalcentraal-connector/commit/7e83aab69cc08bdff66e8aa965feb8534fbdd387))

## [1.7.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.1...v1.7.2) (2024-10-09)

### 🐛 Bug Fixes

* turn off console security for now ([0cbd11e](https://github.com/wearefrank/haalcentraal-connector/commit/0cbd11e148832de76cc34821cbb6f1bf71f71b34))

## [1.7.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.7.0...v1.7.1) (2024-10-09)

### 🐛 Bug Fixes

* remove cert for now ([d8fc762](https://github.com/wearefrank/haalcentraal-connector/commit/d8fc7624abac4d54d6912da827b2284c84c9b71d))

## [1.7.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.6.0...v1.7.0) (2024-09-27)

### 🍕 Features

* SoapUI test cases(SOAP requests) ([0f5f1b5](https://github.com/wearefrank/haalcentraal-connector/commit/0f5f1b591c781152587b372758eb337a3ba8422d))

### 🐛 Bug Fixes

* update the mapping ([2fe5730](https://github.com/wearefrank/haalcentraal-connector/commit/2fe5730b2f3d7bfed04b946a1a14e0b98dcf1c4c))

## [1.6.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.5.4...v1.6.0) (2024-09-12)

### 🍕 Features

* extend ladybug table with soapaction column ([202b820](https://github.com/wearefrank/haalcentraal-connector/commit/202b8204943f2dc455e6cb74786a21731f07c3fa))

### 🐛 Bug Fixes

* SoapAction Error message ([ce1bfdb](https://github.com/wearefrank/haalcentraal-connector/commit/ce1bfdb7a6c764f080e5d8b8c259d094f8dde444))

## [1.5.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.5.3...v1.5.4) (2024-09-06)

### 🐛 Bug Fixes

* deploy ([ab16e44](https://github.com/wearefrank/haalcentraal-connector/commit/ab16e44d42c6a7fe5d0afd5c466db4ce71178adc))

## [1.5.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.5.2...v1.5.3) (2024-09-04)

### 🐛 Bug Fixes

* error handling ([44dfecf](https://github.com/wearefrank/haalcentraal-connector/commit/44dfecf47de03f92b0afb7fa23ea76bebf02b29b))

## [1.5.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.5.1...v1.5.2) (2024-08-28)

### 🐛 Bug Fixes

* update the API-KEY value ([bb29310](https://github.com/wearefrank/haalcentraal-connector/commit/bb293108f2db45e7ea3d56f4dd315b79fc4b60c7))
* update the filename ([85de886](https://github.com/wearefrank/haalcentraal-connector/commit/85de88652cdd9f2d693e3e52d8626471911aaa85))

## [1.5.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.5.0...v1.5.1) (2024-08-21)

### 🐛 Bug Fixes

* small refactor to make everything use the outway ([e4872c1](https://github.com/wearefrank/haalcentraal-connector/commit/e4872c1051fe1cd18375ee349d06d8a5967d6444))

## [1.5.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.4.3...v1.5.0) (2024-08-21)

### 🍕 Features

* 'isDiginetwerk' property is now set during deployment ([1368b6d](https://github.com/wearefrank/haalcentraal-connector/commit/1368b6dcfb5aa72e943e3327bf4ee5e769e4ef95))

## [1.4.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.4.2...v1.4.3) (2024-08-20)

### 🐛 Bug Fixes

* hardcoded apikey for test environment ([e58fe45](https://github.com/wearefrank/haalcentraal-connector/commit/e58fe45f1a8132f3e04a3a3cdddd39203b3fece0))

## [1.4.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.4.1...v1.4.2) (2024-08-20)

### 🐛 Bug Fixes

* token response validator ([7e572b0](https://github.com/wearefrank/haalcentraal-connector/commit/7e572b02761efa2653e83b5cefa148a85aca97d3))

## [1.4.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.4.0...v1.4.1) (2024-08-20)

### 🐛 Bug Fixes

* add oauth properties/placeholders ([8ba8272](https://github.com/wearefrank/haalcentraal-connector/commit/8ba8272bf8ce92eb6b15b0c8cfb676b944ea0ce3))
* Merge pull request [#17](https://github.com/wearefrank/haalcentraal-connector/issues/17) from wearefrank/renaming ([8783355](https://github.com/wearefrank/haalcentraal-connector/commit/8783355c9f51ed4ef50afdaac460501235503d87))

## [1.4.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.8...v1.4.0) (2024-08-20)

### 🍕 Features

* finish renaming ([ed2d017](https://github.com/wearefrank/haalcentraal-connector/commit/ed2d017a7b9d5ce8bbdee296449f448bd424c48b))

### 🐛 Bug Fixes

* configuration.names property ([5fe411e](https://github.com/wearefrank/haalcentraal-connector/commit/5fe411e7a0468e0825cc248930c81347ac29754f))
* first renaming ([c5a918c](https://github.com/wearefrank/haalcentraal-connector/commit/c5a918c924ecdb7c8fe0577b00f8b08c69678da2))
* renaming ([daaeab1](https://github.com/wearefrank/haalcentraal-connector/commit/daaeab189e4d99937f0fb0406618d5811d4e96df))
* soap Configuration.xml file ([6b4daab](https://github.com/wearefrank/haalcentraal-connector/commit/6b4daabb45d559c664ec7a8fb364103b5506825a))

## [1.3.8](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.7...v1.3.8) (2024-08-20)

### 🐛 Bug Fixes

* oauth switch ([dfa8048](https://github.com/wearefrank/haalcentraal-connector/commit/dfa80484b99ae5af8027a196e661e2821445f4ac))

## [1.3.7](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.6...v1.3.7) (2024-08-19)

### 🐛 Bug Fixes

* update name/add fields ([22e2018](https://github.com/wearefrank/haalcentraal-connector/commit/22e20180b99f100e7199a1b9920b5a8c58a0c5f6))

## [1.3.6](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.5...v1.3.6) (2024-08-15)

### 🐛 Bug Fixes

* isDiginetwerk=false for now ([5054e7b](https://github.com/wearefrank/haalcentraal-connector/commit/5054e7bbdae99f48107277aa92c04841da92c3ee))

## [1.3.5](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.4...v1.3.5) (2024-08-13)

### 🐛 Bug Fixes

* more syntax ([e6c4d86](https://github.com/wearefrank/haalcentraal-connector/commit/e6c4d86fe7ca19456e017fd1c1965cf0fab1756c))

## [1.3.4](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.3...v1.3.4) (2024-08-13)

### 🐛 Bug Fixes

* Merge pull request [#10](https://github.com/wearefrank/haalcentraal-connector/issues/10) from wearefrank/oauth ([53beb50](https://github.com/wearefrank/haalcentraal-connector/commit/53beb508aea56664746b93f9c45629ae271335ae))
* more syntax ([97e02f6](https://github.com/wearefrank/haalcentraal-connector/commit/97e02f65ea1bd3ea0addb7705c7a6a7f6afc1531))

## [1.3.3](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.2...v1.3.3) (2024-08-13)

### 🧑‍💻 Code Refactoring

* soap project definition path ([03d8192](https://github.com/wearefrank/haalcentraal-connector/commit/03d81920d0fa1681a909377495dc0cf9ad788a6f))

## [1.3.2](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.1...v1.3.2) (2024-08-13)

### 🐛 Bug Fixes

* dumb syntax error ([6d46b1c](https://github.com/wearefrank/haalcentraal-connector/commit/6d46b1c001c32d986c0c417afaec8adcd0da86de))
* Merge pull request [#9](https://github.com/wearefrank/haalcentraal-connector/issues/9) from wearefrank/oauth ([afc5f51](https://github.com/wearefrank/haalcentraal-connector/commit/afc5f51f9b004a312a26be2b83a482114990fa0f))

## [1.3.1](https://github.com/wearefrank/haalcentraal-connector/compare/v1.3.0...v1.3.1) (2024-08-13)

### 🐛 Bug Fixes

* add oauth config to DeploymentSpecifics ([54f1abf](https://github.com/wearefrank/haalcentraal-connector/commit/54f1abfdb66e1963002735923d5cc2ae08aaff01))
* make sure oauth config is included ([9b6d16e](https://github.com/wearefrank/haalcentraal-connector/commit/9b6d16eb5d1c49c2d4a7b4a9f61ba7916cff5870))
* Merge pull request [#6](https://github.com/wearefrank/haalcentraal-connector/issues/6) from wearefrank/oauth ([de054de](https://github.com/wearefrank/haalcentraal-connector/commit/de054def245d05814623a15a6c3f82115eb69587))
* move diginetwerk properties to global DeploymentSpecifics ([fc0ed02](https://github.com/wearefrank/haalcentraal-connector/commit/fc0ed029aee2601b255ec470870f4ef85222b183))

## [1.3.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.2.0...v1.3.0) (2024-08-12)

### 🍕 Features

* BRP zoek personen ([616cdf4](https://github.com/wearefrank/haalcentraal-connector/commit/616cdf477b594a289e9a7e231e2224e6f84287b5))

## [1.2.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.1.0...v1.2.0) (2024-08-08)

### 🍕 Features

* add Oauth ([559360b](https://github.com/wearefrank/haalcentraal-connector/commit/559360bb4223d2d17342e3bcbb105978490e475c))

## [1.1.0](https://github.com/wearefrank/haalcentraal-connector/compare/v1.0.0...v1.1.0) (2024-08-08)

### 🍕 Features

* add Bv03 response wrapper ([cd83bda](https://github.com/wearefrank/haalcentraal-connector/commit/cd83bda04215394f1846509db956863acfa9de04))
* add credentialfactory to docker file ([3af7af0](https://github.com/wearefrank/haalcentraal-connector/commit/3af7af0bae611cc65e6eb80303ee177edbd6a622))
* add database check ([60158a4](https://github.com/wearefrank/haalcentraal-connector/commit/60158a43e04b3d76e5d9caada4eb901f868c6eb4))
* add errorStore with scheduler (workaround) ([6685edd](https://github.com/wearefrank/haalcentraal-connector/commit/6685eddd04ddd54cc7933eba85a5ace2eceb354e))
* add mapping for BRP API Personen ([6a0a156](https://github.com/wearefrank/haalcentraal-connector/commit/6a0a15636938185c1f7b713baf986682045b8d7e))
* add postgress connection through docker ([29c3048](https://github.com/wearefrank/haalcentraal-connector/commit/29c3048507dec53eda8b254f8d21e189c00e5eb6))
* Add retry param ([767721f](https://github.com/wearefrank/haalcentraal-connector/commit/767721f863bd28b4ead696322903f21308baccf8))
* first working version of adapters with end-to-end connectivity ([e26d54e](https://github.com/wearefrank/haalcentraal-connector/commit/e26d54e933e465e421e37abd4433e4835dcbc463))
* main flow implementation ([f6600af](https://github.com/wearefrank/haalcentraal-connector/commit/f6600af74e5d34d761d9031a85198f4e952fa39a))
* split up flow to add afnemersindicatie flow ([1d5c560](https://github.com/wearefrank/haalcentraal-connector/commit/1d5c5607c0632f36ea5c54bdd1c25775bd844d53))
* working logic subscription, base structure ([1db1435](https://github.com/wearefrank/haalcentraal-connector/commit/1db1435142b9b3c2e9e9064b8a804aead4c52ce4))

### 🐛 Bug Fixes

* instance.name in DeploymentSpecific.properties ([c96fe46](https://github.com/wearefrank/haalcentraal-connector/commit/c96fe46d7b4b5726ffbaba193b430b3126eba8a8))

### 🧑‍💻 Code Refactoring

* change configurations names docker ([db426e5](https://github.com/wearefrank/haalcentraal-connector/commit/db426e52a88cdcf8d38cb2faca0c163d228ae1c2))
* change param X-API-KEY ([5e3da02](https://github.com/wearefrank/haalcentraal-connector/commit/5e3da02027a7b9607234a2807fa5c31506667418))
* change pw credentials ([083900b](https://github.com/wearefrank/haalcentraal-connector/commit/083900b799eeb29823b5c875df453e1976357760))
* change to name appid ([97aa2fa](https://github.com/wearefrank/haalcentraal-connector/commit/97aa2fafa9b32805fe47267613d8e26ef555d671))
* create one configuration for post request ([74b19dc](https://github.com/wearefrank/haalcentraal-connector/commit/74b19dc11395181fc2b88d111afca708e116c60f))
* fix small bugs ([c4ba240](https://github.com/wearefrank/haalcentraal-connector/commit/c4ba240ad1838396acf00014177d569994c0a734))
* merge endpoints to one place ([e2fe02d](https://github.com/wearefrank/haalcentraal-connector/commit/e2fe02dcf107c2bdbffb5e377f2c791aa50ba6a2))
* remove datasourcename ([efba1cb](https://github.com/wearefrank/haalcentraal-connector/commit/efba1cb70e7eae8baa51f8887f7a47574fbf4527))
* small change ([7b636c2](https://github.com/wearefrank/haalcentraal-connector/commit/7b636c286948755758c7d0d2004eeeb3629eaaf5))
* small mistake :9 ([0040b53](https://github.com/wearefrank/haalcentraal-connector/commit/0040b53048051601257c6de67eb43347807d9a56))
* typo ([eb8e6a6](https://github.com/wearefrank/haalcentraal-connector/commit/eb8e6a6612616c1d17e9c7e058fd00c866b75b1f))
* typo ([827bb2a](https://github.com/wearefrank/haalcentraal-connector/commit/827bb2a31c8d729207fe57aa1b770c1860cc89ce))
* X-API-KEY ([f39f06a](https://github.com/wearefrank/haalcentraal-connector/commit/f39f06af03570505236813595cdd39689f08924e))

### ✅ Tests

* add initial tests enviroment ([66c4fdb](https://github.com/wearefrank/haalcentraal-connector/commit/66c4fdb6c9e2b2b650ff3a6e359b2ae54ec2cedf))

### 🔁 Continuous Integration

* remove locked sementic release version ([60cbb8a](https://github.com/wearefrank/haalcentraal-connector/commit/60cbb8aad2afda2f4b2a4fe7ab0e903c82e4b821))

## 1.0.0 (2024-05-30)


### 🐛 Bug Fixes

* instance.name in DeploymentSpecific.properties ([#2](https://github.com/wearefrank/haalcentraal-connector/issues/2)) ([2269828](https://github.com/wearefrank/haalcentraal-connector/commit/22698284babd58f40a9e690d1c39b3d368e7f963))


### 🔁 Continuous Integration

* apply fix from skeleton repository ([#1](https://github.com/wearefrank/haalcentraal-connector/issues/1)) ([621a7e2](https://github.com/wearefrank/haalcentraal-connector/commit/621a7e2555f191e069965903b9374456a470a976))
* update workflows ([45d22fe](https://github.com/wearefrank/haalcentraal-connector/commit/45d22fee7f54753ef50a843f2bf8ea77c4f1268f))
