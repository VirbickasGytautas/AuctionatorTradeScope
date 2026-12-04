## 5.1.0

- Market Scanner displays equipment suffixes and tracks each variant separately where Auctionator reports variant data.
- Focus an item field in TradeScope and Shift-click an item in your bags or on the auction house to paste its link.
- Shift-click a scanner item icon to fill the visible auction search. Click the row normally to open its market history.

## 5.0.0 — Stable release (published 23 November 2026)
- Promoted from user-tested `5.0.0-rc1` without changes to game behavior other than version metadata.
- A single unified TradeScope window, contextual help, embedded Terminal and Gold History, combined Activity / Quality page, improved charts and crafting navigation.
- Seven beta7 gameplay checks and five RC1 smoke checks confirmed in WoW Forever.
- GitHub Actions on `main` passed **28 Lua 5.1 test suites**, `luac5.1` syntax validation and ZIP packaging (run [45140016911](https://github.com/VirbickasGytautas/AuctionatorTradeScope/actions/runs/45140016911)).
- Git tag [`v5.0.0`](https://github.com/VirbickasGytautas/AuctionatorTradeScope/tree/v5.0.0) points to commit `986ced9`.
- CurseForge publishing workflow [45141207710](https://github.com/VirbickasGytautas/AuctionatorTradeScope/actions/runs/45141207710) succeeded, including the tagged upload of `AuctionatorTradeScope-v5.0.0-forever.zip` for WoW Forever 1.60.1.
- Existing SavedVariables, price history, journal, portfolio and crafting calculations are preserved. No automatic trading.

### Historical candidate details
The following entries describe earlier *unpublished candidates* when they were under test; their pending release gates no longer apply to the current 5.0.0 stable release.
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
- Replaced the two windows with one TradeScope navigation shell, Market → Terminal first, Trading → Gold history.
- Removed static HOW IT WORKS help panels in favor of contextual ? and hover hints. Preserved craft scan status within the page.
- No new trades, no data migrations, no CurseForge release.

## 5.0.0-beta1 — Professional Terminal UX preview (local testing)
- Replaces the top grid of twelve equally weighted tabs with a compact, grouped left sidebar: Market, Analytics, Trading, Crafting. All twelve tools remain accessible.
- Gives Scanner and Strategies the entire 946-pixel work area; their permanent 'How it works' sidebars are replaced with contextual header help.
- Scanner uses labeled item/discount/price/score/risk columns and a clear empty state with a scan action.
- Strategies widen the evidence list and show one next step when reliable source data is missing.
- No change to economic calculations, trades, Auctionator integrations or SavedVariables. Combat lockdown stays active.
- Remaining ten pages retain their existing content while the 5.0 migration is tested. Do not publish this beta to CurseForge.

## 4.6.0 — Trading Strategies and Combat UI Safety

### Trading Strategies
- New read-only research page: Value watch (verified scanner discounts), Exit review (known-cost positions) and Concentration (share of priced bag stock).
- Displays relevant recent evidence, risk controls and missing-data warnings. Signals do not predict or guarantee a completed trade.
- Profile dropdown, localized item icons, tooltips and market history links.

### Emergency combat protection
- On entering combat, all TradeScope-owned windows, popup graphs, delayed crafting previews, minimap tool flyouts, and addon option dialogs close immediately.
- Opening the addon UI via /ats commands, minimap, chart hovers, wallet shortcuts or Pro buttons is blocked during combat.
- Windows remain closed after combat; WoW's native windows are left alone.

### Compatibility and release status
- Preserves Trading Journal, Portfolio, Auctionator history, crafting, alerts, and previously saved data.
- WoW Forever 1.60.1 (Interface 16001), Lua 5.1.
- Automated tests passed; in-game testing of this combat patch remains outstanding.
- CurseForge publication is **not** triggered by the main-branch merge; tagged upload is deferred until explicitly approved.

## 4.6.0-beta2 - Combat Window Safety (local game test)
- Automatically closes all TradeScope windows, mini tool palettes and floating graphs when combat begins.
- Prevents the addon UI from opening via buttons, slash commands and tooltip previews during combat.
- Never restores closed windows after combat; native WoW windows are unaffected.
- Preserves Trading Strategies beta1 and previously saved data; publishing is deferred.

## 4.6.0-beta1 - Trading Strategies (local game test only)
- Read-only strategy research: value watch, exit review with known-cost scenarios, and stock concentration warnings.
- Transparent freshness/quality/risk gates; unknown data means no candidate, not a made-up signal.
- Dedicated localized page in the Pro workstation, directly selectable profile and item icons.
- No purchases, listings, automatic orders, profit guarantees or SavedVariables schema changes.
- No CurseForge upload.

## 4.5.0 - Stable Release

### Trading Portfolio
- Inventory view: current bag stock and a clearly labeled **last-observed bank snapshot**.
- Confirmed sales view: Auction House invoice receipts, gross amounts, fees and net revenue; unknown purchase cost is shown as unknown profit, **not** zero profit.
- Cost Basis view: open Journal positions, weighted-average purchase cost and realized/estimated P&L when an acquisition price is recorded.
- Allocation view: item shares by selected source, wide visual bars, market-price coverage, bank-age and concentration warnings. Inventory value, Journal cost and historical revenue are **not** added together.

### Auction mail and interface
- Optional automatic Journal import of verified completed auction-mail purchases and sales when the mailbox is opened. Strict invoice validation, source labels and repeated-mail protection. Enable in the Journal or with `/ats mail on`.
- Matching 21px item icons in Portfolio and Trading Journal, including late-load retries and visible placeholders; cleaner layout of localized names and amounts.
- Existing charts, scanner, crafting tools and history remain available.

### Important limitations and compatibility
- Import is **off by default** on a fresh installation; it cannot recover deleted mail and does not take items or gold. Incomplete or ambiguous invoices are not imported.
- Revenue cannot be treated as profit for items with unknown acquisition cost. Bank counts reflect the last visit; market values use recent local Auctionator observations, not guaranteed sale prices.
- Previously saved Journal, market history, recipes, watchlist and settings are preserved; new mail and inventory state is stored in separate namespaces.
- Built from the user-tested **4.5.0-beta6** without changes to the feature logic. WoW Forever 1.60.1 (Interface 16001).

## 4.5.0-beta6 - Item icons (local test)
- Trading Journal now shows an icon next to every recorded item, consistent with the Portfolio and Market Scanner.
- Portfolio and Journal retry missing icon textures even when item names are already cached.
- A visible question mark remains until client item metadata becomes available; late-loaded icons update on screen.
- No data/accounting schema changes and no CurseForge publication.

## 4.5.0-beta5 - Portfolio UI polish (local test)
- Item icons appear in Stock, Sales, Cost Basis, and Allocation, matching the scanner.
- Allocation now displays wide, thicker distribution bars and explicit percentages, with clearer row alignment.
- Fallback icons and page transitions are regression-tested. No accounting or saved-data changes.
- Testing build only; not published to CurseForge.

## 4.5.0-beta4 — Allocation & Concentration (local beta)
- Portfolio now shows how observed value or verified receipts are distributed across items.
- Choose bags, bank snapshot, Journal cost or confirmed sales from a dropdown, without double counting.
- Displays top-item shares, coverage and risk-of-concentration indicators; old bank data and missing quotes are flagged.
- SavedVariables and previous transaction accounting are unchanged. No CurseForge publication.

## 4.5.0-beta3 - Live Stock & Verified Revenue (local test)
- Automatically reads bag contents; last-known bank contents from bank visits.
- Portfolio tabs: Stock, Sales (confirmed mail receipts), Cost basis (Journal positions).
- Shows gross/net auction receipts and fees when cost basis is unknown; profit remains unknown.
- Market valuations exclude missing/stale observations; existing history and data are preserved.
- No automatic assumption of how inventory was acquired. No CurseForge publication.

## 4.5.0-beta2 - Auction mail import preview (local testing)
- Optional capture of confirmed Auction House BUY/SELL invoices when opening the mailbox.
- Imports only when item, quantity, actual price and seller fees can be verified.
- Persistent duplicate protection, no automatic item/gold collection, and diagnostics for skipped mail.
- Use the Trading Journal Auto-mail toggle or /ats mail on. Disabled by default.
- No automatic import of past deleted mail, pending sales or auction price/supply changes.
- Not published to CurseForge.

## 4.5.0-beta1 - Trading Portfolio (local test)
- Portfolio for open manually recorded positions, with weighted-average purchase cost.
- Unrealized estimates after fees, separate realized result, missing/stale price flags and per-item details.
- Accessible via Portfolio in the Workstation header or Trading Journal.
- No auto-imported trades, no SavedVariables migration, and no CurseForge publication.

## 4.4.0 - Stable Release
- Modular source layout and independently maintained Pro workstation pages, chart placement and crafting preview.
- Trading Journal: manual BUY/SELL entries, filter by selected item/type/date, eight-row history pagination, per-sale cost basis, auction fees, realized profit and ROI.
- Partial and unmatched sales are labeled; unmatched units are excluded from realized P&L.
- Market Terminal: corrected watchlist/paging button alignment, restored watchlist and Pin/Unpin, improved footer spacing without an extra shadow.
- All existing saved prices, trades, recipes and settings remain compatible; no SavedVariables migration.
- Built from tested 4.4.0-beta7; no automatic import of auction transactions.

## 4.4.0-beta7 - Footer shadow removal (local test)
- Removed the extra dark footer panel; kept the bottom separator and controls in place.
- No functional or saved-data changes; not published to CurseForge.

## 4.4.0-beta6 - Footer layout (local game test)
- A taller, shaded footer separates terminal controls from the window border.
- Tools button and caption are vertically centered; watchlist arrows and Pin fit above the footer.
- Watchlist, journal, charts and saved data remain unchanged. Not published.

## 4.4.0-beta5 - Terminal Layout Correction (local test)
- Restored watchlist, pagination arrows and Pin/Unpin controls.
- Realigned the watchlist and its navigation to avoid footer overlap.
- Lowered the Tools button slightly.
- Trading Journal dropdowns and saved data are unchanged. Not published.

## 4.4.0-beta4 - Journal and Terminal UI Patch (local testing)
- Aligned the journal entry form, summaries, filter row and navigation.
- Direct selection dropdowns for item, transaction type and period.
- Improved empty state, page arrows and Undo button placement.
- Removed the old terminal watchlist panel and displaced pagination arrows.
- No changes to saved data or trading calculations; not published.

## 4.4.0-beta3 - Local Testing Build
- Trading journal: filter by item, transaction type, and time range; browse older entries with pagination.
- Sale details: per-trade average cost, matching status, commission, realized P&L and ROI.
- Refactored crafting calculator: independent recipe picker and material report renderer.
- Opening journal reports no longer changes saved trade rows.
- No automatic trade collection or SavedVariables schema migration. Test only, not published.

## 4.4.0-beta2 - Internal test build
- Split graph tooltip placement and crafting preview into separate Lua modules.
- Extracted manual journal persistence and added read-only per-item analytics.
- Added a small journal summary and automated regression checks.
- No data migration, automatic trade capture, or CurseForge publication.

## 4.4.0-beta1 - Code organization preview
- Modularized source files and decomposed the Pro workstation interface into separate pages.
- Retained prior stable 4.3.0 market and crafting behavior and saved data.
- Test-only local beta; not published to CurseForge.

## 4.3.0 - Stable Release
- Crafting Intelligence 2.0: batch crafting quantities, inventory-aware reagent requirements, and grouped material shopping lists.
- Estimated batch costs, auction proceeds, profit and ROI, respecting unknown market prices and multi-output recipes.
- Fixed supply-decline cursor and last-sample hover on the right chart boundary.
- Improved chart bar clipping and kept crafting instructions in the right sidebar.
- Tested in-game after 4.3.0-beta5; existing history, recipes, settings and SavedVariables are preserved.

## 4.3.0-beta5
- Fixed the supply-decline graph cursor at the final time interval.
- Prevented decline bars from overlapping the right-hand chart axis.
- Kept the crafting help in its sidebar; no history or settings were reset.

## 4.3.0-beta4 - Craft recipe help in right panel
- Removed the misplaced helper line below the recipe search field.
- Recipe usage instructions now appear under HOW IT WORKS.
- Dynamic scan and recipe status text is also shown there.
- No changes to crafting calculations or saved data.

## 4.3.0-beta3 - Crafting Intelligence 2.0 (UI polish)
- Craft calculator: aligned the helper text below the recipe search field.
- Craft calculator: reduced the brightness of the helper text for a cleaner look.

## 4.3.0-beta1 - Crafting Intelligence 2.0 (Batch Preview)
- Added batch crafting quantities (1-999) with live recalculation.
- New buy quantities and grouped shopping list for missing ingredients.
- Full-batch market cost, additional purchase cost, output revenue, profit and ROI.
- Respects multiple outputs per recipe, shared reagent stock and missing quotes.
- Existing saved data remains compatible; game-client verification pending.
