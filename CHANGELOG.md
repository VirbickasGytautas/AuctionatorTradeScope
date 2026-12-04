## 5.1.0

- Market Scanner displays equipment suffixes and tracks each variant separately where Auctionator reports variant data.
- Focus an item field in TradeScope and Shift-click an item in your bags or on the auction house to paste its link.
- Shift-click a scanner item icon to fill the visible auction search. Click the row normally to open its market history.

## 5.0.0 — Stable release (published 23 November 2026)
- Promoted from the game-tested 5.0.0-rc1; functional Lua code unchanged except version metadata.
- Unified TradeScope window, consolidated Activity / Quality page, improved crafting navigation and OHLC chart layout.
- Confirmed 7 beta7 gameplay checks plus 5 RC1 smoke checks.
- GitHub Actions [Build Only #45140016911](https://github.com/VirbickasGytautas/AuctionatorTradeScope/actions/runs/45140016911): all 28 Lua 5.1 regression tests, syntax checks and ZIP packaging passed.
- Tag [`v5.0.0`](https://github.com/VirbickasGytautas/AuctionatorTradeScope/tree/v5.0.0) published from main commit `986ced9`; [CurseForge upload workflow #45141207710](https://github.com/VirbickasGytautas/AuctionatorTradeScope/actions/runs/45141207710) succeeded.
- SavedVariables and existing market, crafting, portfolio and journal data preserved; no automatic trading.

### Historical pre-release entries
Older notes below describe the validation stages **before** the 5.0.0 stable release. Their pending status statements are historical.
## 5.0.0-rc1 — Pre-release candidate (not published)
- Identical functionality to game-tested 5.0.0-beta7; only version strings change in game modules.
- Expanded Build Only validation from 20 selected checks to all test scripts, with Lua 5.1 syntax verification.
- Adds pre-release readiness gate for TOC/Core, combat, unified window, charts and packaging.
- No SavedVariables changes, no public tag, no CurseForge publication. In-game RC smoke test remains pending.

### 5.0.0-beta7 — Candlestick chart / item-strip separation (local test)
- Anchored the OHLC plot below the selected-item identity strip with a 24 UI-unit gap; chart textures no longer share the item icon/name area.
- Rebalanced chart height and moved summary/legend below the plot without changing data, candle calculations or other pages.
- Market, Journal, Portfolio, crafting data, combat guard and SavedVariables remain unchanged. Local test only; no CurseForge publication.

### 5.0.0-beta6 — Craft Calculator selection and workspace fix (local test)
- Saved recipes now appear as a two-column inline browser when no recipe is selected, instead of an empty ingredient table.
- Material pagination and financial summary move directly below the visible ingredient rows when a recipe is selected.
- Catalog-to-calculator navigation selects the recipe without reopening the suggestion popup; programmatic text changes are ignored unless the recipe field has focus.
- Explicit Saved recipes search, typing, keyboard selection and Esc dismissal remain supported.
- SavedVariables, cost/profit formulas, market data and combat protection unchanged. No CurseForge publication.

### 5.0.0-beta5 — Workspace Optimization (local test)
- Market Activity and Data Quality combined into a two-column research view with a shared item. Legacy `/ats quality` opens the merged tab.
- Bottom navigation rows aligned; Strategies, Portfolio, Journal and Craft Catalog use more vertical space.
- No saved-data, analysis-math or combat-guard changes. In-game tests pending; no CurseForge publishing.

### 5.0.0-beta4 — Unified page geometry (local UI test)
- Active page label is now below TradeScope; common top offset is reduced from 104 to 74.
- Embedded Terminal uses native 1:1 layout and reanchored controls instead of legacy modal insets.
- Gold History reflows plot, cursor hitbox and period controls to the shared workspace instead of enlarging a modal.
- No market math, saved data, or combat-guard changes. In-game test required; no CurseForge publication.

### 5.0.0-beta3 — Responsive workspace fixes (local UI test)
- Enlarge embedded Terminal and Gold History within the unified window and restore sidebar icons.
- Widen OHLC/RSI/MACD plots, heatmap, scanner, alert rules/history, recipe catalog and shared item rows; increase visible result rows where space allows.
- Keep 14 unified navigation entries, contextual tooltips, saved data, combat guard and market math unchanged.
- Build-only; requires in-game visual testing, do not tag or publish to CurseForge.

## 5.0.0-beta2 — Unified Terminal
Single-window UI: embedded market terminal and character gold history, 14 navigation entries, no permanent how-to sidebars; contextual ? and field tooltips. No data migrations. Test build only.

## 5.0.0-beta1 — Professional Terminal UX preview (local testing)
- Replaces the top grid of twelve equally weighted tabs with a compact, grouped left sidebar: Market, Analytics, Trading, Crafting. All twelve tools remain accessible.
- Gives Scanner and Strategies the entire 946-pixel work area; their permanent 'How it works' sidebars are replaced with contextual header help.
- Scanner uses labeled item/discount/price/score/risk columns and a clear empty state with a scan action.
- Strategies widen the evidence list and show one next step when reliable source data is missing.
- No change to economic calculations, trades, Auctionator integrations or SavedVariables. Combat lockdown stays active.
- Remaining ten pages retain their existing content while the 5.0 migration is tested. Do not publish this beta to CurseForge.

## 4.6.0 - Trading Strategies and combat UI safety
- Built from 4.6.0-beta2 without changing Lua business logic; version and documentation only.
- Trading Strategies page with three read-only research profiles: recent high-quality scanner discounts, estimated known-cost exits, and concentration in currently valued bags.
- Strict evidence, quote freshness and quality/risk requirements; missing data yields no signal.
- Emergency combat lockdown: PLAYER_REGEN_DISABLED immediately closes all TradeScope-owned windows, floating charts, crafting previews, tool flyouts and addon options; no UI opening via addon APIs during combat.
- Restoring the market terminal when Pro closes is explicitly disabled during combat. Native Blizzard windows and item tooltips are not affected.
- No automated Auction House actions; no SavedVariables migration, import or destructive changes.
- Automated CI tested: 18 Lua 5.1 suites, complete TOC validation and ZIP integrity. In-game verification pending before CurseForge tag/publication.

## 4.6.0-beta2 - Emergency combat lockdown and UI safety
- New Engine/Combat.lua listens for PLAYER_REGEN_DISABLED/ENABLED and immediately dismisses every TradeScope-owned top-level window: Dashboard, Pro tools, wallet, floating graphs, craft preview, minimap flyout, addon configuration and confirmation dialogs.
- Pro's OnHide cannot re-open the dashboard during combat; queued craft previews and automatic hover graphs are cancelled.
- Blocks all manual opening methods and /ats UI commands during combat, with UnitAffectingCombat and InCombatLockdown fallbacks. Native WoW windows/item tooltips remain untouched.
- Windows never auto-reopen at combat end. No transaction, scanner, strategies, market history or SavedVariables changes.
- Added Lua 5.1 combat regression including event transitions, no-restore, option panels, stock popups and complete UI entry-point coverage.
- Build-only beta branch; no CurseForge tag or publication.

## 4.6.0-beta1 - Trading Strategies research foundations
- New read-only Strategy Research page with a header shortcut, preserving the original ten tool buttons.
- Value watch: relies on a user-initiated scanner run not older than 24 h and verified quote age <=6 h; requires >=12% median discount, >=8 observations, quality >=55, risk <=55, score >=25, quantity >=3 and observed volatility <=65%.
- Exit review: existing character's Journal cost positions; actual observed quote <=6 h, estimated ROI after configured fee >=10%; excludes unknown cost and incomplete quotes.
- Concentration: identifies >=50% exposure within the priced subset of physical bags; shares never include unknown/stale values or assume the bags' acquisition cost.
- Visible refusal states when sources are unavailable or stale; profile dropdown, row icons, explanatory tooltips and page navigation.
- No trading automation, no speculative backtest and no modification to past trades or SavedVariables; gameplay testing required before any stable release.
- 17 Lua regression suites in GitHub Actions. Build-only branch; no CurseForge publication.

## 4.5.0 - Stable Trading Portfolio and verified auction-mail accounting
- Promoted the in-game-tested 4.5.0-beta6 revision. No functional Lua changes except the version constant in Core.lua.
- Opt-in automatic import of completed Auction House BUY/SELL invoices via the in-game mailbox, with strict field validation and duplicate protection; no collecting attachments or gold.
- Trading Journal retains manual transactions and records validated mail imports with their source; confirmed gross/net revenue and auction fees are tracked separately from cost-basis profit.
- Trading Portfolio distinguishes current bag stock, last-known bank contents, known-cost Journal lots and confirmed sales. No double counting across data sources.
- Per-item Allocation uses a directly selected source, broad progress bars, percentage labels, coverage diagnostics and concentration warnings; stale bank snapshots and prices are identified.
- Consistent late-loading item icons and readable row layouts in Market Scanner, Portfolio and Trading Journal, with a visible unknown-icon placeholder.
- Added character-scoped mail-deduplication and inventory-snapshot SavedVariables without resetting existing history, watchlists, recipes, settings or journal data.
- Limits: no recovery of deleted mail; no assumption that sale revenue is profit without a recorded cost; no direct auction transaction capture without opening the mailbox.
- WoW Forever interface 16001; last candidate 4.5.0-beta6 passed the in-game regression checklist.

## 4.5.0-beta6 - Resolve missing icons and add Journal item images
- Fixed name-only item cache entries: texture data continues to load and retry even after the name is available.
- Shared 21px overlay icon renderer for all Portfolio modes and Trading Journal, matching the Market Scanner item layout.
- Added a visible '?' placeholder until the real icon arrives, avoiding the thin empty mark seen on some WoW Forever items.
- Bounded refresh of visible list rows, including pagination/mode switching and clearing hidden entries, without spamming the entire item database.
- Preserved the existing trade accounting, mail importer, market calculations, saved data and 640px allocation bars.
- Local beta only: no CurseForge release or tag.

## 4.5.0-beta5 - Portfolio icons and readable allocation bars
- Added 21px localized item icons to all four Portfolio views: Stock, Sales, Cost Basis and Allocation, using the same metadata source as Market Scanner.
- Replaced the tiny right-aligned 120x3 allocation line with a high-contrast 640x7 distribution track beneath each item name and value; kept explicit numeric percentages.
- Split Portfolio rows into a fixed item-name column and a separate right-aligned metrics column to reduce collisions with long localized names.
- Restored question-mark fallback when item metadata is not yet cached and cleared icons/bars when rows are hidden or modes/pages change.
- All Portfolio accounting, mail import, existing SavedVariables and published stable release are unchanged.
- Local-only beta for UI regression tests; no CurseForge publishing.

## 4.5.0-beta4 — Portfolio allocation and source concentration
- New Portfolio Allocation page with an explicit dropdown: priced bags, last-known bank, open Journal cost or confirmed AH net revenue.
- Ranked per-item shares, lightweight row bars, top-one and top-three coverage metrics, and hover source details.
- Alerts for missing/stale quote coverage, 50%+ single-item concentration, and bank snapshots older than 24 hours.
- Uses one non-overlapping data source per calculation; never mixes cash, physical inventory and journal positions into misleading total capital.
- Maintains Trading Journal, confirmed mail import, saved data and earlier graphs without migrations.
- Test-only beta; no CurseForge upload or stable tag.

## 4.5.0-beta3 - Automatic stock and confirmed auction revenue
- Added bag inventory snapshots independent of crafting tracking and a per-character bank snapshot updated on bank visits.
- Separate Portfolio modes for physical Stock, confirmed auction Sales and Journal Cost Basis.
- Confirmed invoice sales report gross receipts, fees and net revenue even without a corresponding purchased lot; unmatched profit remains unknown.
- Current bag and last-known bank quantities display separately; stale or missing Auctionator quotes do not contribute to valuations.
- Preserved matched-only weighted average journal profit, manual trades, old records and watched items.
- Fixed the unreadable 'Mail: 0 / ?0' UI status to show new imports and pending items clearly.
- SavedVariables compatibility: added only a namespaced per-character portfolio stock snapshot; no forced migration or loss of old data.
- Game-test beta only; no release tag and no CurseForge upload.

## 4.5.0-beta2 - Opt-in confirmed auction-mail import
- Added invoice-based auction-mail reading on MAIL_SHOW / MAIL_INBOX_UPDATE in WoW Forever.
- Auto-imports only fully validated BUY/SELL invoices with unambiguous item ID, count and price; completed sales require positive payout and matching bid/buyout, deposit and commission.
- An opt-in toggle in the Trading Journal (or /ats mail on/off/scan/status) controls import. No auto-collection of items, money or opening mail text.
- Mail fingerprints prevent repeated imports; indistinguishable simultaneous mails, pending payouts, uncertain prices and unresolved items are held for diagnostic review.
- Imported entries are marked as mail-sourced and feed the existing manual-journal portfolio without modifying previous trades.
- Added mail-specific regression tests. Game-testing beta only; no CurseForge publishing.

## 4.5.0-beta1 - Manual Trading Portfolio foundations
- Added read-only portfolio accounting from the current character's manual Trading Journal purchases and matched sales.
- Exposed open quantity, weighted-average cost, invested amount and separate realized/unrealized estimates.
- Mark-to-market uses real Auctionator history quotes, with a 7-day freshness limit; missing/stale prices are identified and excluded from valuation totals.
- Added the Portfolio page to the Trading Workstation header and a direct button in the Trading Journal; existing ten tabs remain on two rows.
- The 4.4.0 SavedVariables schema and calculation semantics are unchanged; no automatic trade capture or inventory assumptions.
- Local test beta; no CurseForge upload or version tag.

## 4.4.0 - Stable modular architecture and Trading Journal improvements
- Promoted the in-game-tested 4.4.0-beta7 sources without gameplay or trading calculation changes.
- Reorganized Lua modules and split the former ProUI workstation into shared controls, independent pages and a window controller.
- Separated chart placement and crafting preview from the graph renderer; separated journal storage and read-only analytics from market calculations.
- Added manual Trading Journal filters by item, BUY/SELL and last 7/30/90 days, pagination, weighted-average matched cost basis, fees, realized P&L and ROI.
- Improved manual journal detail tooltips and stopped read-only reporting from adding temporary fields to saved transactions.
- Refined the Market Terminal footer, watchlist and navigation; retained existing watch items and Pin/Unpin behavior.
- Preserved the SavedVariables schema, market history, saved recipes and existing crafting calculations.
- Automatic auction transaction capture is not included. No migration is required.
- Official WoW Forever interface 16001; 4.4.0-beta7 was user-tested in-game.

## 4.4.0-beta7 - Remove footer shadow
- Removed the extra dark semi-transparent footer texture introduced in beta6.
- Retained the clean divider, 56-unit footer spacing, aligned Tools button and hint.
- Watchlist, arrows, Pin/Unpin, graphs, Trading Journal and SavedVariables are unchanged.
- Local-only testing patch; no CurseForge publication or tag.

## 4.4.0-beta6 - Footer spacing and button alignment
- Enlarged the terminal bottom footer strip from 43 to 56 UI units and added a soft, inset background.
- Centered the Tools button inside that strip and aligned the footer caption with it.
- Moved watchlist entries and pagination slightly upward, retaining all eight rows, arrows and Pin/Unpin.
- Preserved the Trading Journal dropdowns, charts, previous functionality and SavedVariables.
- Game-test build only; no CurseForge publication or release tag.

## 4.4.0-beta5 - Restore watchlist and terminal alignment
- Restored the Market Terminal watchlist with all eight entries per page, prev/next arrows and Pin/Unpin actions.
- Moved watchlist rows into a compact grid and aligned navigation controls inside the left panel, above the footer separator.
- Lowered the bottom-right Tools / Back to chart button by eight UI pixels without changing its behavior.
- Restored the original bag-drop action that adds the selected item to watchlist.
- Retained the working 4.4.0-beta4 journal dropdowns, history controls and SavedVariables schema.
- Local-only build; no CurseForge upload or release tag.

## 4.4.0-beta4 - Trading Journal UI alignment and dropdown patch
- Reworked the journal entry form, action buttons, summary surface, filter row and pagination.
- Added scanner-style popup selectors for item scope, BUY/SELL and 7/30/90-day periods.
- Menus select an option directly without repeated button cycling.
- Moved Undo last trade alongside BUY/SELL, added empty state and disabled invalid page navigation.
- Removed the visible legacy watchlist and misplaced paging arrows from Market Terminal.
- Watchlist SavedVariables and /ats add API remain intact; dropping a bag item no longer silently adds a hidden watch entry.
- No journal accounting or SavedVariables schema changes. Build-only beta, no CurseForge upload.

## 4.4.0-beta3 - Trading Journal 2.0 filtering and Crafting UI decomposition
- Added journal filters for selected item, BUY/SELL, and rolling 7/30/90-day periods, with eight-row pagination.
- Added per-transaction matched cost, fees, realized profit and ROI in sale hover details; partial/unmatched sales remain explicitly marked.
- Exposed deterministic journal paging and retained weighted-average cost basis from the full transaction history, regardless of display filters.
- Stopped JournalReport from writing transient _pnl fields into SavedVariables when viewing reports.
- Extracted the crafting material/summary renderer and recipe picker into UI/Pro/Craft modules, preserving the existing sidebar recipe instructions.
- New unit and UI-mock regression tests cover journal filters, paging, trade entry, unsaved filter state and crafting report drawing.
- Manual journal only: auction events are not automatically imported. Build-only beta; no GitHub release tag or CurseForge upload.

## 4.4.0-beta2 - Chart separation and Journal 2.0 foundations
- Separated graph layout/axes from tooltip collision placement and deferred crafting preview.
- Moved the manual journal ledger and its existing entrypoints into Finance/Journal/Ledger.lua.
- Added read-only JournalAnalysis for weighted-average P&L, transaction counts, fees, unmatched sales and per-item positions.
- Added a compact journal summary without modifying saved transactions, history or SavedVariables schema.
- Added journal regression coverage; no automatic auction transaction capture yet.
- Build-only beta branch; no CurseForge publication or release tag.

## 4.4.0-beta1 - Modular code layout (refactor only)
- Reorganized addon Lua sources into Engine, Data, Market, Crafting, Finance, Localization and UI directories.
- Split the former 2,724-line ProUI.lua into shared helpers, independent tool pages and a window controller.
- Preserved the original TOC ordering, API surface, all graphical settings, inventory data, market calculations and SavedVariables.
- Updated Lua regression harness paths and PowerShell release validation.
- Development-only beta: no new Trading Journal 2.0 features; no CurseForge release tag or upload.

## 4.3.0 - Stable Crafting Intelligence 2.0
- Promoted the in-game-tested 4.3.0-beta5 source without changing addon calculations or SavedVariables.
- Includes batch crafting (1-999), bag/bank reagent availability, missing purchases and grouped buy lists.
- Includes graph cursor and supply-decline bar boundary fixes from beta5.
- WoW Forever (Interface 16001); automated GitHub-to-CurseForge publishing with release tags.

## 4.3.0-beta5 - Chart cursor and distribution bar boundary fix
- Keep supply-decline hover values and last observation time visible at the right-hand edge of the selected range.
- Do not show a synthetic zero in a decline cursor when fewer than two quantity snapshots exist.
- Keep decline bars inside the plot area, including partial final time buckets.
- Preserved crafting sidebar helper text and the removal of the obsolete hint below recipe search.
- No changes to historical data, scanning, alert rules, or SavedVariables.

## 4.3.0-beta4 - Craft recipe help moved to sidebar
- Removed the fixed helper line beneath the recipe search input.
- Moved recipe scanning and selection instructions into the right HOW IT WORKS panel.
- Scan progress, errors, and recipe selection feedback now appear in that panel, not below the input.
- Craft calculations, recipe selection, and SavedVariables are unchanged.

## 4.3.0-beta3 - Crafting Intelligence 2.0: UI polish
- Craft calculator: aligned the helper hint under the recipe input field.
- Craft calculator: darkened the helper hint font slightly for better readability and lower glare.

## 4.3.0-beta1 - Crafting Intelligence 2.0: batch foundation
- Added editable batch size (1-999 crafts) to the crafting calculator, saved across sessions.
- Reagent quantities, market cost, additional cash expense and net auction revenue scale with the batch.
- Recipe output-per-craft is respected; market profit and ROI are calculated separately from cash-basis profit.
- Added a Buy column with needed purchasing quantities and a grouped Buy List for repeated reagents.
- Available bag/bank stock is allocated only once across repeated ingredient IDs; missing prices remain unknown.
- Single-recipe results remain backward-compatible when batch size is 1.
- This is a feature beta, not a verified in-game release.

## 4.2.1.7-beta1
- Test automatic CurseForge packaging.

## 4.2.1.6 - Unified Terminal & Pro Layout
- Unified Market Terminal and TradeScope Pro backgrounds, gold separators and frame borders.
- Removed stacking transparent backdrop layers; only one surface responds to each window transparency setting.
- Embedded market chart background and trade calculator now inherit terminal transparency rather than creating opaque rectangles.
- Standardized the Market Terminal plot viewport for combined price/quantity, price, quantity and supply-decline charts.
- Item-tooltip graph layouts, history, price calculations, alerts, recipes and SavedVariables are unchanged.

## 4.2.1.5 - Market Scanner dropdown and opacity controls
- Market Scanner sorting now uses a drop-down with Opportunity, Discount and Risk modes.
- Added independent background transparency settings for Market Terminal, TradeScope Pro and tooltip charts (0-100%, default 0%).
- Changes apply immediately without fading buttons, icons, chart lines or native WoW item tooltips.
- No changes to market calculations, data history or existing alert rules.

## 4.2.1.4 - 2026-11-12
Market research field synchronization and search popup fix

- Fixed the saved autocomplete popup reopening over restored item fields when returning to TradeScope Pro or changing tabs.
- Kept item suggestions visible only during active user typing; preserved mouse and Enter selection.
- Shared the last selected market item across Price Alerts, Candles, Market Activity, Trading Journal, Indicators, Heatmap and Data Quality.
- Persisted the shared market selection in existing settings without deleting historical data or saved recipes.
- Standardized all applicable item fields to Item / ID (Предмет / ID), and aligned the candlestick search and refresh button to the other research tabs.
- Crafting recipe search remains independent of market-item search.

## 4.2.1.3 - 2026-11-12
Market terminal layout adjustment

- Moved the Trader tools / Back to chart toggle from the top header to the bottom-right of the market terminal.
- Retained Alerts, TradeScope Pro and Gold History in the header.
- Reserved space for the bottom switch so the informational footnote does not overlap it.
- No changes to price history, graph calculations, trading logic, or SavedVariables.

## 4.2.1.2 - 2026-11-12
Smart Alerts condition selector polish

- Replaced cycle-through condition button with a nine-option, WoW-native popup selector.
- Grouped rules into price limits, price changes, and market analytics.
- Highlighted the active rule and added per-option units and brief RU/EN tooltips.
- Close the selector on selection, Escape, or switching tabs.
- Preserved saved rules, thresholds, event history and all market calculations.

## 4.2.1.1 - 2026-11-12
Classic WoW button and interface polish

- Added a shared Classic WoW-inspired visual style for action buttons throughout TradeScope Pro, market terminal, graph and balance controls, and add-on settings.
- Clear visual distinction between saving/confirming (green), deleting/clearing (red), navigation (muted blue), and standard actions (warm bronze).
- Smart Alerts now shows contextual Enable or Disable labels and button colors for the selected rule.
- Added native action icons where they fit to Save condition and Remove selected, with bilingual explanations for deletion.
- Active Pro tool tabs and graph mode tabs now have distinct gold highlights instead of resembling ordinary buttons.
- Standardized hover, pressed and disabled appearances, with fallback borders for clients without frame backdrops.
- No changes to alert triggers, price history, calculations, inventory tracking, or SavedVariables.

## 4.2.1 - 2026-11-12
Smart Alerts 2.0

- Added observation-based alerts for prices above/below thresholds, price deviation from historical median, price changes, listing quantity decreases, volatility and Opportunity Score with maximum Risk Score.
- Alerts are checked only after Auctionator records new market observations; they do not poll the auction house or claim confirmed sales.
- Added per-item configurable conditions, individual enable/disable controls, cooldown persistence across reloads and a bounded per-realm notification journal.
- Added quick access to alert configuration from the market terminal, clickable event history and separate controls for sound, chat and screen notifications.
- Added a Smart Alerts 2.0 settings section for history requirements, data quality, default risk ceiling and log retention.
- Preserved existing price threshold alerts and existing history, recipes, gold records and SavedVariables.

## 4.2.0.5 - 2026-11-11
- Apply the existing tooltip graph delay to crafting recipe output and ingredient hover charts.
- Show native item and equipment comparison tooltips immediately; display the TradeScope chart only after the configured delay.
- Cancel pending charts if the cursor leaves the row, the recipe changes or the Pro tab closes.
- No changes to price history, crafting calculations or SavedVariables.

## 4.2.0.4 — 2026-11-11
Recipe picker mouse selection fix

- Fixed saved-recipe dropdown selections being lost when the search input loses focus.
- Recipe rows now select on mouse-down, with click fallback and current-row bindings.
- Preserved Enter/Esc, filtering, scanning, and recipe history.

## 4.2.0.3 - 2026-11-11
- Simplified crafting calculator recipe selection: search input, scan available open-profession recipes, and saved-recipe dropdown.
- Removed unreliable live-profession selector and direct selected-recipe import buttons.
- Recovered readable names for legacy saved recipes from client item information when available; retain ID fallback if item data cannot be loaded.
- Search saved recipes by name or output item ID, with Enter/Esc and mouse-wheel support.
- Scan profession recipes in small batches and display completed/skipped counts.
- Preserved existing recipe/material records, market history and user settings.

## 4.2.0.2 - 2026-11-11
- Crafting Calculator: aligned recipe search, selection and import controls with other Pro research tabs.
- Replaced the old full-width seven-button recipe dropdown with a compact, scrollable, icon-based list.
- Added Open profession and Saved recipes modes, substring matching with exact/prefix matches first, keyboard selection, Enter and Esc handling, and dismissal on focus loss/outside click.
- Market graphs avoid overlapping the native item tooltip and equipped-item comparison tooltips; tooltips remain visible while moving from an ingredient or result to its interactive chart.
- Chart placement adapts to the available screen space; on exceptionally small displays the optional chart is withheld rather than covering the standard WoW tooltip.
- No SavedVariables migration; market calculations, historical data and recipes unchanged.

## 4.2.0.1 - 2026-11-11
- Market Scanner UI polish: all four scan/filter/name/sort actions now share a single aligned toolbar row.
- Replaced the scanner's red full-width result buttons with a continuous dark list and subtle hover highlighting.
- Unified the TradeScope Pro window background across header, navigation, content and footer; kept thin separators.
- Integrated the help panel into the main background without a separate opaque block.
- No changes to market scoring, sorting logic, scan data, settings or SavedVariables.

## 4.2.0 — 2026-11-11
- Market Scanner 2.0: Opportunity Score and Risk Score (0–100), both based on local observations, not guaranteed profit or sale probability.
- New scanner sorting: opportunity score, discount, or lowest uncertainty.
- New filters: minimum Opportunity Score, maximum Risk Score, maximum unit price in gold.
- Scanner result tooltips show score components, freshness and data limitations.
- Existing saved results remain valid and display unknown scores until rescanned; no SavedVariables reset required.
- Retains WoW Forever 16001, English/Russian UI and current history, recipes, and account balances.

## 4.1.1 - 2026-11-11
- Technical Indicators 2.0: EMA, RSI, MACD and Bollinger Bands use one observed closing quote per configurable time bucket. Missing buckets are not filled.
- Long gaps between market observations restart the indicator series without connecting disconnected values.
- Wilder RSI(14) on 15+ observed buckets; optional and explicitly marked preliminary RSI after at least four buckets. Clear messages explain insufficient history.
- RSI 30/50/70 guides, MACD histogram, vertical crosshairs and exact observed values on hover.
- Separate settings for time bucket, gap reset, periods, RSI warm-up and indicator visibility, in English and Russian.
- Applied the same gap-aware EMA/Bollinger approach to candlestick overlays. Existing data and settings are preserved.
- Tested calculations for monotonic, flat, duplicate, short and gapped histories; validated both UI localizations in a WoW API mock. Live WoW Forever testing remains necessary.

## 4.1.0.2 - 2026-11-11
- Centered fixed-height hover highlights on their actual metric labels in Market Activity and Data Quality.
- Unified left alignment and highlight width for both tabs; tooltip contents and calculations unchanged.
- SavedVariables format unchanged.

## 4.1.0.1 - 2026-11-11
- Bilingual (ruRU/enUS) hover explanations for every result row in Market Activity and Data Quality.
- Explain sources, time coverage, price/supply changes and the meaning and limits of both indexes.
- Add subtle hover highlighting and update the Pro help panel instructions for those two tabs.
- Clear stale values when no item is selected; do not change stored data or market calculations.

## 4.1.0 - 2026-11-11
- Market Data Engine: lazily normalize stored price observations without deleting existing SavedVariables or rebuilding all item histories on login.
- Consolidate same-second updates and deduplicate legacy/canonical observations in the analysis view.
- Read-through in-memory cache for recent item histories (expires after 20 seconds and invalidates immediately on new observations).
- Preserve the distinction between observed scans, tooltip checks and older historical entries; report actual occupied time buckets and missing intervals in Data Quality.
- Limit estimated supply reductions to actual neighboring observations within a configurable maximum scan gap; unobserved hours remain unknown, not zero sales.
- New Options > History & Data Quality section for configuring the maximum gap and explaining coverage limitations.
- Bounded history storage and incremental work in the market scanner for large local Auctionator databases.
- New engine diagnostics in `/ats doctor`.
- No changes to saved market history, wallet history, recipe catalog, trade journal, or minimap settings required.

## 4.0.16 - 2026-11-11
- Automatic minimap bezel alignment adapts to map diameter; manual dragging preserves custom positioning. Added a reset-position button in minimap settings.
- Display addon version in Pro and keep the Pro status text inside a dedicated bottom bar.
- Stabilize crafting graph previews when switching recipes, hiding a tab, or encountering an unexpected graph rendering error; reset zoom only for a different item.
- Add `/ats doctor` diagnostics for WoW Forever API, bank events, crafting stock and minimap positioning. No SavedVariables are deleted.

## 4.0.15 - 2026-11-10
- Fixed a minimap radius clamp that kept the launcher inside the gold bezel.
- Minimap dragging now adjusts both position angle and distance for manual fine tuning.
- Added addon version to the minimap button tooltip and quick-tools panel.

## 4.0.14 - 2026-11-10
- Item chart previews when hovering over crafting output and reagent rows, with graph zoom and hover persistence.
- Adjusted minimap launcher outward to center it over the circular border.
- Contained the Pro workstation footer within the dark panel for consistent terminal styling.

## 4.0.13 - 2026-11-10
- Crafting calculator now shows one combined "In stock" amount rather than separate bag/bank counts; the calculation of needed purchases uses that same total.
- Display the timestamp of the latest bank check below the crafting cost table and inside material tooltips.
- Prefer reliable combined GetItemCount totals when available to avoid double counting a stale bank snapshot after transfers.
- Recenter the minimap launcher on the minimap gold rim and adjust the artwork alignment.

## 4.0.12 — 2026-11-10
- Fixed incorrect owned material totals after moving items from bank to bags on WoW Forever.
- Added legacy container API fallback when partially implemented C_Container methods return empty results.
- Cross-check bag and bank quantities using live GetItemCount when available, even when a replacement bank UI hides the Blizzard BankFrame.
- Preserved saved bank snapshots for times when the bank cannot be queried.
- Added /ats stock <itemID> to show bag, bank, and game API counts for debugging custom clients.

## 4.0.11 - 2026-11-10
- Refresh the crafting inventory display automatically after moving materials between bags and bank.
- Wait for bag update bursts to settle before recounting; refresh the bank snapshot on close.
- Poll stock while bank is open for custom WoW Forever bank interfaces that do not emit standard events.
- Manual Refresh prices / stock forces a new inventory scan; optional GetItemCount fallback for recently moved items.
- Retain previously saved bank counts and all SavedVariables.

## 4.0.10 — 2026-11-10
- Fixed bottom footer layout in Recipe Catalog: added stable spacing between paging buttons and informational text.

## 4.0.9 — 2026-11-10

- Fixed a WoW Forever startup error when registering unsupported `PLAYERBANKBAGSLOTS_CHANGED` event. All optional bank events are now registered safely without aborting addon loading.
- Refresh bank snapshots on `BAG_UPDATE` while the bank is open, improving compatibility with clients that use older bank update events.
- Preserves previous item histories, crafting recipes, inventory snapshots and settings.

## 4.0.8 — 2026-11-10

- The recipe catalog now lists all imported recipes, including loss-making and recipes with missing market prices. Profit/ROI sort applies to fully priced entries; the profit-only filter is optional and disabled by default.
- Per-ingredient checkboxes in the crafting calculator (enabled by default). Excluded reagents are clearly marked and their cost is omitted only at the user's request.
- Optional personal ingredient stock tracking for bags and the last accessible bank snapshot. Displays stock, additional material purchases, market-basis profit and cash-outlay profit separately. Bank quantities are labeled by observation time and may be stale.
- New related settings; existing TradeScope data and imported recipes are preserved.

## 4.0.7 — Profitable crafting scanner / Сканер выгодного крафта

- Replaced the optional Dashboard/Workspaces tab with Profitable Crafts in TradeScope Pro and the minimap palette. Old workspace SavedVariables are preserved but no longer shown.
- Ranks imported profession recipes by estimated profit after auction fees or by ROI; scans only fully known material costs and crafted-item quotes, without inventing missing prices.
- Click any ranked recipe to open its full material breakdown in the existing crafting calculator.
- Import available recipes from the currently open profession incrementally (five per frame) to avoid blocking the WoW interface; missing/unsupported recipes are skipped, with progress status.
- Added separate preferences for minimum profit, minimum ROI, import limit, and scanner visibility. English and Russian labels are included.
- Historic observations, recipe storage, trade journal, and other settings remain compatible.
- Rankings are estimates based on last known Auctionator quotes, not guaranteed sales or actual crafting profit.

## 4.0.6 — Read-only crafting recipe cost breakdown / Простой просмотр себестоимости крафта

- Replaced editable ingredient fields with a read-only recipe materials table: icon, localized name, quantity, last-known unit price, line total.
- Choosing a recipe or importing a selected profession recipe immediately displays resource costs, estimated sale revenue after auction fee, and profit/loss where all prices are available.
- Supports recipes with up to 40 materials across pages; no silent omission of materials.
- Missing Auctionator prices are shown explicitly. Incomplete material cost is never reported as a complete total or reliable profit.
- Keeps full recipe IDs and saved recipes internally; existing market, gold and settings SavedVariables remain compatible.
- Russian and English user interface supported.

## 4.0.5 — Crafting picker, reagent names and price alert guidance / Рецепты, имена ингредиентов и пояснения сигналов

- Recipe autocomplete closes after selection, including when text is updated programmatically.
- Imported crafted products and reagents display cached localized names while retaining their numeric IDs for cost calculations.
- The profession API reagent names and textures are saved to the local item cache when available; unresolved names are labeled as item IDs instead of guessed.
- Above/below alert buttons have RU/EN tooltips, clear comparisons, examples, and scan-only monitoring details.
- Existing SavedVariables and market history remain compatible.

## 4.0.4 — Profession import and unified research layout / Импорт профессий и единый интерфейс

- Unified the item-selection controls in Candles, Activity, Indicators, Heatmap and Data Quality; these tabs now show a matching item icon, localized name, quality tint, ID and number of observations.
- Aligned research inputs, action buttons and content positions across these tabs. Repeated item-name headings were removed from the results.
- Expanded indicator descriptions and hover help for EMA, RSI, MACD, MACD Histogram and Bollinger Bands in English and Russian.
- Rebuilt the crafting importer to support classic `GetTradeSkill*` and available `C_TradeSkillUI` profession APIs.
- Added an in-addon profession recipe picker, searchable by localized recipe name with a fallback to importing the recipe selected in the game's profession window.
- Recipe selection fills the crafted item, produced quantity, reagent IDs and reagent quantities. Imported data may be edited before saving the calculation.
- Safeguards reject unsupported alternative reagents, unresolvable ingredients and recipes larger than the six-field form rather than silently dropping material costs.
- Existing SavedVariables, market observations, watches and trading journal are preserved.
- Actual support for the profession window on customized WoW Forever client must be verified in game.

## 4.0.3 — Scanner item identification / Распознавание предметов сканера

- Scanner shows only items with confirmed localized names by default. A toggle displays unknown IDs without inventing names.
- Added a throttled client item-information request queue and a manual "Load item names" action.
- The market price database alone cannot guarantee that the server can resolve every item ID. All scan results stay available, including unknown IDs when explicitly enabled.
- New scanner visibility preference in Scanner & Alerts options; both English and Russian supported.
- SavedVariables and existing market history remain compatible.

## 4.0.2 — Scanner item details and minimap launcher

- Scanner results now include item icons and open the exact stored item variant in the market terminal.
- Item names/icons load when the game client provides asynchronous metadata; unknown item IDs remain labeled as IDs rather than guessed.
- Improved retry and refresh of selected item details after client cache updates.
- Replaced the square minimap launcher with a small circular, transparent, gold-rimmed icon.
- Maintains all existing SavedVariables and bilingual labels.

## 4.0.1 — WoW Forever UI polish and reliability

- Fixed Lua error while scanning unknown item IDs (`ItemInfo.lua:153`); unknown items now safely show ID placeholders until item data becomes available.
- Rebuilt TradeScope Pro into two rows of icon-labeled tabs and a full-width content panel styled consistently with Market Terminal.
- Added contextual help panels to every Pro tab and hover descriptions on data input fields.
- Added item name/ID/link autocomplete with icon suggestions across item fields in Pro (alerts, candles, activity, journal, crafting, indicators, heatmap, reliability, workspaces).
- Item fields preserve selected item IDs internally even while displaying a readable name.
- Fixed Market Terminal / TradeScope Pro window overlap, with Market Terminal restored after closing Pro.
- Replaced sprawling minimap icons with a compact, collapsible, two-column tools palette and preserved per-tool visibility preferences.
- Kept existing price and gold history, settings, manual transactions and watchlists unchanged.

## 4.0.0 — Advanced trading workstation

- Added market deal scanner and scan-triggered price alerts with adjustable thresholds.
- Added OHLC chart, EMA/Bollinger overlays, RSI and MACD computations.
- Added observation-based activity score and data reliability scoring.
- Added manual trading journal with realized P&L and inventory cost basis.
- Added recipe cost calculator with optional profession import.
- Added weekday/hour price heatmap and three item workspaces.
- Added a dedicated tool window and individual settings categories.
- Added expandable, draggable minimap launcher with configurable tool shortcuts.
- All calculations are based on locally observed quotes; no verified sales claims.

## 3.6.0 — 2026-11-10
- Added mouse-following crosshair and last-known observation tooltip to every market chart: combined price/supply, price, quantity and estimated supply decreases.
- Crosshair works in both item-tooltip graphs and the separate market terminal, including multi-panel layouts.
- Values are drawn from recorded scans; price and quantity are not interpolated between scans.
- Supply reduction shows its own observed time bucket, not an invented persistent sales count.
- Zoom with mouse wheel remains usable over chart plotting areas.
- English and Russian crosshair labels; SavedVariables and existing history preserved.
- Removed the CurseForge publishing walkthrough from the release archive.

## 3.5.2 — 2026-11-10
- Added an interactive vertical crosshair to the character gold history only.
- Hovering displays exact known gold balance with native coin icons, cursor time and timestamp of the last actual observation.
- Between observations, the last known recorded amount is shown (not an interpolated estimate).
- Gold chart now uses stepped lines to reflect discrete changes in currency, and extends known balances across periods with no new observation.
- Crosshair and tooltip follow the mouse and hide on leave. Zoom and previous tracking data remain compatible.
- English and Russian labels added.

## 3.5.1 — 2026-11-10
- Fixed Lua error in break-even help tooltip on WoW Forever: GameTooltip:SetText now uses a client-compatible argument signature.
- No history, settings, or watchlist reset required.

## 3.5.0
- Redesigned trading calculator: separate gold, silver and copper fields prevent ambiguous decimal-gold entry.
- Added per-item purchase quantity and saved quantity per realm/item.
- Added unit sale price, unit net revenue, batch purchase total, batch sale revenue, total profit/loss and ROI.
- Fixed negative profit incorrectly showing as missing data; added break-even explanation in a hover tooltip.
- Added English and Russian translations for the extended calculator.
- Existing price history, watchlists and saved purchase costs are preserved.
- Results assume all units sell at the last observed Auctionator price; deposit losses and actual liquidity are not included.

## 3.4.1 — 2026-11-10
- Search/autocomplete indexes items known to the Auctionator price database and item information cached by WoW; not limited to watched items.
- Search accepts partial Russian/English item names and numeric item IDs. Results have a scrollable, opaque dropdown.
- After selection, the search field remains empty; chosen item is displayed separately.
- Dropping an item automatically adds it to the watchlist and resets the drop target.
- Added native gold-coin icon by the buy-price entry in the trade calculator.
- Aligned the "Linear price trend" checkbox in chart settings.
- Reduced repetitive UI refresh events while indexing item info.
- No SavedVariables reset; compatible with 3.3.x.

## 3.3.0 — WoW Forever — 2026-11-10

- Replaced tooltip/terminal zoom multiplication with reversible discrete hours (1h to 90d); no longer stuck at a rounded 1-hour minimum.
- Item names and icons survive `/reload` through a small SavedVariables metadata cache; item selection displays human-readable names rather than internal links.
- Added UTF-8-safe truncation with `...`, local item-name autocomplete and gradual discovery of resolvable Auctionator database item names.
- New market-terminal **Trader tools** page: price/median deviations, range position, observed 24h momentum, stale data age, supply-pressure proxy, data coverage and confidence.
- New editable trade calculator for buy price, net after fee, expected P/L, ROI and break-even, with per-item saved buy costs and configurable fee.
- Added ruRU/enUS translations and a separate **Trader tools** settings category.
- Removed the unreliable NPC vendor resale overlay and merchant settings; other charts and wallet history are unchanged.
- Compatible with existing `AuctionatorTradeScopeDB` data; no reset required.

## 3.2.0 — 2026-11-10

- Improved NPC merchant cost lookup across custom merchant frames and paged inventory; added merchant tooltip hook, search diagnostics and session caching.
- Item selection retains the original hyperlink; item names and icons refresh after cache loading and can fall back to bag item textures.
- Character wallet zoom uses reversible preset steps (including 1 -> 2 hours); repositioned the controls below the graph and added a scale label.
- Compatible with existing 3.x TradeScope history and settings.

# Changelog

## 3.1.0 — WoW Forever — 2026-11-10

- Fixed NPC resale lookup by matching hovered item IDs against the merchant item list instead of relying on a specific merchant button name; calculates ordinary coin cost per unit and preserves demand warnings.
- Added a dedicated draggable character-gold window accessible by `/ats balance`, the market terminal, and the settings panel; includes 24h / 7d / 30d presets, mouse-wheel zoom, zoom buttons, time/coin axes, and persistent presentation after coin hover.
- Gold tracking remains opt-in. If it is disabled, the wallet window offers an explicit Enable button. Histories are saved per character.
- Hiding the chart legend now reallocates the unused left column to the graph; grid, both axes, tick labels, all series and date marks reflow together.
- Updated Russian/English UI strings, help, installation notes and CurseForge checklist.
- No deletion or conversion of TradeScope 3.0 saved data is required.


## 3.0.0 — WoW Forever — 2026-11-10

- Renamed addon folder and TOC to `AuctionatorTradeScope`; fresh saved variables `AuctionatorTradeScopeDB` (no migration by design).
- Redesigned market terminal with WoW dialog styling, selected item icon, bag item drop target, direct bag-hover selection, watchlist and compact chart tabs.
- Added mouse-wheel zoom for tooltip and terminal graphs, plus zoom/reset buttons in the terminal.
- Added tooltip/chart hover handoff, retaining the floating chart while the cursor is over it.
- Added configurable plot legend and five independent series colors.
- Replaced text currency abbreviations with Blizzard native money coin icons, including axis labels.
- Added optional per-character coin balance history shown over money amounts in the backpack.
- Added optional NPC purchase-to-auction resale estimate, configurable auction fee, and heuristic demand score that never treats availability decreases as confirmed sales.
- Added General, Charts, Analysis, Colors & Legend, Wallet and NPC Resale options sections; maintained ruRU and enUS translations.
- Retained price, supply, estimated-decrease and dual-axis combined charts, trend and moving-average overlays.
- License and CurseForge publishing metadata updated for Gytautas Virbickas.

Note: No version is claimed to be tested in a live WoW Forever client until real in-game validation has been performed.
