# krushit_avdev_shopping_app


Project Layouts
- Configuration : Handles the working of the application such as API management, DB management and Data Integration and Integraty
- CustomWidgets : Widgets which were customily made to be reused to avoid copy/paste traditonal method and reduce file size and code size
- Pages : Bifurcated multiple view sections per screen designs. This helps in isolation of bug and increases the fix time
-- Carts : Pages related to cart
-- Product Details : Pages related to details of indivudal product
-- Product Screen : Landing pages

Performance / API minimization
- Use pagination (page size e.g. 20) and cache fetched pages in memory (and optionally in local DB). When user scrolls back, no new API calls.
- Keep cart persisted in local SQFlite; reads/writes only on changes.
- Debounce refreshes and avoid duplicate simultaneous API calls (guard in notifier).

Error handling
- Notify UI with error states (e.g., AsyncValue like states).
- Show retry buttons and friendly error messages.
- Wrap low-level exceptions and return typed failure messages.