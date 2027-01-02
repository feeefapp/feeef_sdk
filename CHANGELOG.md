## 1.24.0

- Packages: `updateVersion` (message, star, picture) and `previewVersion`.
- Files: `weighPictures` and `shrinkPicture`.
- AI: the `text/rewrite` workflow.

## 1.23.0

- **Breaking:** removed the Ecomanager client, which sent the store's key from the app. The feeef API talks to Ecomanager now.

## 1.22.0

- Store Cloud payments: list, save and switch manual methods (BaridiMob, CCP, bank transfer).

# Changelog

## 1.21.0

- `OrderBuyerReportKind.cancel`: the buyer asks the shop to cancel the order.

## 1.20.0

- `Order.buyerReports` (`OrderBuyerReport`): what the buyer said in Feeef Store ("I didn't order this", or a problem), and `orders.resolveBuyerReport`.

## 1.19.0

- `StoreIntegrations.pos` (`StorePosIntegration`): the point of sale integration.

## 1.18.0

- Order protection can hide the store's pages, not only refuse the order: `SecurityOption.page` (`hostingNetwork`) and `SecurityCountriesOption.page`, with `SecurityOptions.crawlers` (`SecurityCrawlersOption`: `search`, `ads`) for the crawlers that may still open them.

## 1.17.0

- Delete messages: `conversations.deleteMessage` (from the inbox, or for the contact too), `InboxMessage.deleted` (`MessageDeletion`) and `AccountCapabilities.delete` (`DeleteCapability`).
- Contact presence: `conversations.presence` (`ContactPresence`) and `AccountCapabilities.presence`.

## 1.16.0

- `StoreCloudPayments.manualMethods` (`StoreManualMethod`: BaridiMob, CCP, bank transfer…) and `canReview`: the manual methods checkout offers, and whether feeef may review their receipts.

## 1.15.0

- Digital products: `Product.digital` (`DigitalDelivery`: files, links, keys, instructions), `products.uploadDigitalFile` / `digitalFileDownloadUrl` / `deleteDigitalFile`, the key pool `products.listKeys` / `importKeys` / `deleteKey`, and on orders `digitalDelivery` / `resendDigitalEmail` / `revokeDigitalAccess`.
- `storeDeposits` (`StoreDepositsRepository`): receipts buyers send for their orders, `list`, `get`, `evidence`, `approve`, `reject`, `requestInformation`.

## 1.14.0

- Files in messages: `messaging.files` (`MessagingFilesRepository`) and `ResumableUpload` send a file in 512 KB parts through feeef and resume with only the missing parts; `files.read` reads a file, or a range of it.
- Reactions and replies: `conversations.react`, `InboxMessage.reactions` (`MessageReaction`) and `quote` (`MessageQuote`).
- `MessagingCapabilities` says what an account carries: `media` (`MediaRule` per kind), `reactions`, `replies`, `native`; also on a conversation. Breaking: `maxSizes` is gone, read `media[kind]?.maxBytes`.
- `messaging.call` reaches the platform's own API as an account.

## 1.13.0

- Link a `telegram_user` account by phone number: `AccountPairing.codeVia` and `needsCode` (state `code_needed`), `messaging.pairing(storeId, accountId, phone:)` makes Telegram send the login code, `messaging.submitCode(storeId, accountId, code)` finishes it (`connected`, or `password_needed` and `submitPassword`).

## 1.12.0

- One templates model (contract `docs/messaging/templates-model.md`), a breaking change. `MessagingTemplate` has a `kind` (`TemplateKind`: whatsapp, message, sequence), `parts` (`TemplatePart`), `variables` (`TemplateVariable`, with the WhatsApp `slot`), `status` (`TemplateStatus`: draft, inReview, approved, rejected, paused), and `usable` / `reason` (`TemplateReason`) when listed for an `account` or `conversation`. `quickReplies` reads the buttons from Meta's components.
- `messaging.templates(...)` answers one `TemplatePage` (filters `kind`, `status`, `account`, `conversation`, `limit`, `cursor`); new `template`, `submitTemplate`, `variables(storeId, order:)` (Cloud's catalog, plus an order's values), and `createTemplate(CreateTemplate.whatsapp | message | sequence)`. `updateTemplate` takes `name` / `texts` or a WhatsApp `content` (`MessagingTemplateDraft.fromTemplate` reads a stored one back). `sendTest(template:, order:)` takes a template id.
- `TemplateContent` is a typed template send (`variables` by key, or `order` and the backend fills them).
- `MessagingRule` and `MessagingConfirmation` name `template` by id; `locale` and `variables` are gone, as are `kMessagingVariables`, `MessagingTemplates`, `MessagingTemplateSlot`, `MessagingTemplateButton`, `MessagingTemplateStatus` and `MessagingError.noOwnNumber`.

## 1.11.0

- New messaging account kind `telegram_user` (a Telegram user account linked by QR, contract `docs/messaging/accounts-model.md` section 8): `AccountKind.telegramUser`, `CreateAccount.telegramUser({name})`, `MessagingAccount.capacity` (`AccountCapacity {level, newChatsLeft, resetsAt, waitUntil}`), `messaging.submitPassword(storeId, accountId, password)` for the `password_needed` pairing state.
- Breaking rename: `WhatsAppPairing` is `AccountPairing` (adds `passwordHint`, `needsPassword`) and `messaging.whatsappPairing` is `messaging.pairing`, since both QR kinds use them.

## 1.10.0

- Messaging accounts (contract `docs/messaging/accounts-model.md`), a breaking rename: "sender" is gone everywhere. `MessagingAccount`, `AccountRef`, `AccountKind`, `AccountOwner`, `AccountStatus`, `AccountFix`, `ConnectOption`, `ConnectVia`, `MessagingAccounts {data, connect}` replace `MessagingSender`, `MessagingSenders`, `ConversationSender`, `MessagingProvider`, `MessagingHealth` (`isQr`, `own` / `platform` and the `embeddedSignup` / `qrConnect` flags are removed; filter by `owner` / `kind`, read `connect`).
- `messaging.accounts()`, one `messaging.connect(CreateAccount)` (a constructor per kind: `whatsappQr`, `whatsappBusinessFacebook`, `whatsappBusinessToken`, `telegramBot`, `sms`; answers `ConnectedAccount`), `deleteAccount`, `syncTemplates(accountId)`, `whatsappPairing(accountId)`; `connectWhatsApp`, `connectWhatsAppQr`, `connectTelegram`, `deleteSender`, `senders` are removed. The accounts routes are a snake_case pass-through of Cloud's JSON like the inbox (`qr_expires_at`, `window_hours`, `max_sizes`, `phone_number_id`); Dart field names stay camelCase. Templates routes too (`account_id`, `slot_info`, `rejection_reason`, `updated_at`, `media_header`). `integrations.messaging` stays camelCase.
- `InboxConversation.sender` is now `account` (`AccountRef`); `lookup`, `start` and `check` take `account`; `MessageCheckResult.sender` is `account`; `MessagingTemplate.sender` / `MessagingTemplates.sender` are `accountId`; `templates(account:)`.
- `store.integrations.messaging` is `{active, confirmation: {…, accounts}, updates: {accounts, rules}}`: `MessagingIntegration.senderId` and `.rules` move to `updates` (`MessagingUpdates`), `MessagingConfirmation.accounts` is new, `MessagingRule.channels` and `MessagingChannels` are removed.

## 1.9.1

- Orders: `createToJson` / `updateToJson` omit null fields so unset optionals (notably `shippingAddress2`) are not sent. Avoids a backend Lucid column-name bug that answered those writes with `INTERNAL_ERROR`.

## 1.9.0

- Recurring expenses: `ff.finance.recurring` (`RecurringRepository`): `list` (with owed / paid-ahead totals), `get` (dues and payments), `create`, `update`, `end`, `delete`, `pay` (wallet, idempotency key; more than owed is paid ahead), `undoPayment`, and `toPay` (`ToPay`: suppliers + recurring + team).
- Team: `setSalary` / `endSalary` and `TeamStaff.salary` (`TeamSalary`): a salary is a recurring item whose dues post to the person's balance. `updateStaff(userId:)` links an account to a profile.
- Breaking: `TeamTrigger.monthly` is gone (salaries are recurring items). Finance pays the team only through Team: `listPayees`, `listPayoutDues`, `FinancePayee`, `createPayout(payeeUserId:)` and the agent/salary payout helpers are removed; `FinancePayout.teamStaffId` / `isTeam` mark a Team payment (`payoutType` `team`). Charges are one-off: `FinanceCharge.frequency`, `createCharge(frequency:)` and `chargeAccrual` are removed.

## 1.8.0

- Team pay: `ff.team` (`TeamRepository`): staff (`list`, `staff`, `createStaff`, `updateStaff`, `assignPlan`), pay plans and rules (`plans`, `createPlan`, `renamePlan`, `archivePlan`, `addRule`, `endRule`; `TeamRuleInput.fixed/percent`, `TeamTrigger`), money (`addEntry` bonus/deduction/adjustment, `pay` with an optional finance wallet, `reverse`), `ledger`, monthly `statement` and `me` (your own pay). A negative `TeamStaff.balance` is an advance.
- `MemberScope.team` / `teamRead`, `StorePermission.teamRead` / `teamWrite`.
- Overview: `MetricsRange.settling`; `TeamRow.owner` / `member`.

## 1.7.3

- `LabImageApi.generate(fields:)`: extra form fields for the Lab image request (Lab Brand sends `brand`, so the server applies Brandstudio's art-direction contract).

## 1.7.2

- Lab Brand: `LabApi.brand` (`LabBrandApi`): `fonts()`, `draft()` (brief → brand kit, optional `textModel`), `revise()` (one message → updated kit, reply and parts to remake) and `vectorize()` (logo take → sanitized SVG in the user's media).

## 1.7.1

- Address rules: `showState` / `showCity` choose whether the state and city fields show, separately from `requireState` / `requireCity` (a required field always shows). `AddressRules.stateShown` / `cityShown` read the result.

## 1.7.0

- Worldwide addresses: `Order` gains `shippingZip`, `shippingAddress2` (also on `OrderCreate` / `OrderUpdate`) and read-only `shippingGeo` (`OrderGeoMatch`). `StoreConfigs.address` holds per-country `AddressRules` overrides (`CityInputMode`, `AddressFieldMode`, `AddressRules.builtInDefault`); `stores.addressRules(storeId, country:)` returns the resolved rules (`StoreAddressRules`) and `defaults` (built-in + platform, without the store's overrides; `defaultsOrBuiltIn`).
- `Realtime.onResync`: fires after the SSE stream comes back from a drop so live screens refetch (Transmit has no replay). `transmit_client` ^1.2.3.

## 1.6.1

- Store page drafts, revision guards, publication, preview, recovery, export and reusable page templates.
- Reviewed template purchases and installs; atomic theme edits, exports and backup restoration.
- Explicit library publication and published-version metadata; runtime-aware storefront URLs.

## 1.5.3

- Keep unresolved AI intent keys across restarts and block changed input until the original request is recovered.

## 1.5.2

- Explicit empty Cloud capability lists disable controls instead of falling back to hardcoded options; automatic provider size is retained as `auto`.

## 1.5.1

- Legacy AI actions persist a workflow key before sending and retain it across unknown responses and application restarts. Async acknowledgements keep their key until completion is observed.
- All paid steps use Feeef Cloud receipts; no automatic paid-call retry is added by the SDK.

## Unreleased

- **removed**: `AiRepository` typedef (`ff.ai` is an `ImageGenerationsRepository`), `ParcelCreateRequest`, `parcelCreateRequestFromEcotrackOrder`, `DeliveryBulkSendApiResult.asLegacyMap`, `ZrexpressCustomer`/`ZrexpressOrderedProduct` (use `ParcelSendCustomer`/`ParcelSendOrderedProduct`), `CloudDeliveryApi.quote` (use `quoteResult`), `FinanceRepository.listReceivables`, the `parcel_create_request.dart` re-export, `CustomStatusMapping` and `StoreConfigs.customStatusMappings`/`customStatusEnabled` (use the orders-v1 status catalog).

- **cloud delivery**: `shipOrders` (`POST …/orders/cloud-parcels/sendMany`) waits up to 15 minutes. A selection of up to 500 orders is one request; Cloud splits it into the courier's 50–100 parcel calls and rests 1–5 seconds between chunks.

## 1.4.0

- **actions**: `updateOrderUsingAi` — builds an updated merchant order **form draft** from natural-language instructions (does **not** persist). Mirrors `updateShippingPriceUsingAi`: supports `order` draft JSON, `orderId`, `mode`, `attachments`, `modelId`, `useSearchGrounding`. Returns `(success, mode, order, message, error, validationErrors, raw)`. Backend: `POST /actions/updateOrderUsingAi`.

- **orders**: add `OrderStatus.followup` — confirmed order that may still need merchant action, between `accepted` and `processing` / `completed`. `StoreOrdersSummary.followup` counts it (defaults to `0` when the API omits the key).

## 1.2.0

- **orders**: add optional `scheduledAt` and read-only `effectiveAt` on `Order` / `OrderCreate` / `OrderUpdate`. List clients should prefer `displayAt` (`effectiveAt ?? scheduledAt ?? createdAt`) for sorting, day separators, and date-range filters so scheduled orders appear as if created on their schedule date. Clear a schedule via `OrderUpdate.setToNull: ['scheduledAt']`.

## 1.0.16

- **actions**: `updateShippingPriceUsingAi` — creates or updates a shipping price configuration using natural language instructions processed by backend AI. Mirrors `updateProductUsingAi`: supports `attachments` (image, url, audio, store, product), `modelId` (catalog text model override), `useSearchGrounding`, and `forceStatus`. Returns a record `(success, mode, shippingPrice, message, error, validationErrors, raw)`. Backend endpoint: `POST /actions/updateShippingPriceUsingAi`.

## 1.0.6

- **stores**: `CustomStatusMapping` adds optional `next` (`List<String>`, default `[]`) — workflow codes (or names) of suggested next statuses. Persisted in `configs.customStatusMappings[].next` JSON; validated on store update by the API.

- **apps**: `AppRepository` methods for visibility JSONB — `getPublicData`, `getPrivateData`, `putPublicData`, `putPrivateData`, `getUserDataMe`, `putUserDataMe`, `getUserDataForUser`, `putUserDataForUser` (see Feeef API docs / `backend/docs/APP_USER_VISIBILITY.md`). OAuth scope **`apps`** is required on developer tokens for per-user developer routes.

## 1.0.5

- **apps**: add optional `logoUrl` to developer OAuth app models (`App`, `AppCreate`, `AppUpdate`) so clients can store and render app branding in admin and OAuth consent flows.

## 1.0.4

- **orders**: `OrderRepository.list()` now accepts optional `storeIds` (list of store IDs) for multi-store order listing. When `storeIds` is non-empty it takes precedence over `storeId`. Use for unified order views across multiple stores.

## 1.0.3

- (Previous releases; add entries as needed.)
