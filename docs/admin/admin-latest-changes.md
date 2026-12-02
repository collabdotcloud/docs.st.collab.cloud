# Administration Console - Latest Changes

The list of changes and fixes in the Administration Console (admin-app)

#### 2026-12-02

**Added**

- Health Check page in the menu. Shows whether each service behind the Administration Console (directory, login, Connections, ticketing, mail) is reachable. Organisation admins see the status of each service.

**Updated**

- The licence filter on the user list is kept when you open a user and go back.

#### 2026-10-26

**Added**

- Filter the user list by licence type, for example to see everyone with a Sametime licence. Selecting all users then selects only the filtered ones.

**Updated**

- Sametime access is now granted and removed together with the user's Sametime licence, including when a user is deactivated or reactivated.

**Fixed**

- Giving a Connections licence back to a user who had one before now reactivates their existing Connections profile, with their email address, instead of failing.
- When adding a Connections licence fails, the message now says why instead of "Something went wrong".

#### 2026-07-28

The Administration Console has been updated to the latest versions of the underlying web technologies. This is mostly behind-the-scenes maintenance, but there are a couple of things you may notice.

**Updated**

- Refreshed look and feel. Buttons, menus, form fields and tables have been restyled. All pages work the same as before.
- New date picker. Choosing a date now uses an updated calendar. Dates are still entered and displayed as DD/MM/YYYY.

**Fixed**

- The Report page no longer comes up blank when one or more organisations cannot be read.
- The Downloads page works again.

#### 2026-01-07

- Minor lookup bug corrected

#### 2026-01-07

- Remove regression bug, which caused a blank screen after a new user had been created.

#### 2026-01-05

- Export users optimized

#### 2025-07-08

- Fixed regression bug in reports to chain

#### 2025-06-16

- Fix for the provisioning api bug. Re-activate a HCL Connections account should now update the email-address properly.

#### 2025-03-19

- Export users failed under certain circumstances

#### 2025-02-25

- Community list is now searchable

#### 2025-02-24

- Support for MFA reset. In case a user has lost the MFA device, an admin is now able to reset their devices through our admin-app.

#### 2025-02-14

Unlock Users. A user may be locked due too many failed login attempts. Permanently locked users may now be unlocked through the admin app

#### 2024-12-16

The "Generate Export" function is now active again.

#### 2024-12-05

The "Generate Export" function has been temporarily disabled.
We are working on bringing it back as soon as possible.

**Fixed**

- Community list added creator column
- Community list title column wider

#### 2024-09-11a

**Fixed**

- Regression bug: Person search works again.

#### 2024-09-09

**Added**

- Report to chain see [here](/admin/report-to-chain)

#### 2024-08-24

**Fixed**

- Guest accounts assigned wrong type

#### 2024-07-29

**Fixed**

- The entries in the users community list display a login message.

#### 2021-09-16

**Added**

- Create, view, rename and delete Sametime Groups
- Add users to Sametime Groups
- Remove users from Sametime Groups

#### 2021-05-10

**Added**

- Remove Connections subscriptions from one or more users
- Deactivate one or more users

---

#### 2021-05-05

**Added**

- Ability to switch between different subscriptions for a user, such as between Connections Guest and Conenection Guest Paid

---

#### 2021-05-03

**Added**

- Section in User Page that shows which communities they belong to, and whether an owner or a members

---

#### 2021-03-30

**Added**

- Add Support Role attribute to users

**Fixed**

- Internal communities links configured incorrectly

---

#### 2021-03-19

**Added**

- My communities
- Community Details
- Community Members
- Community Owners
- Parent Community
- Sub Communities

---

#### 2021-03-17

**Updated**

- Sidebar includes Connections profile pictures where applicable

---

#### 2021-03-12

**Added**

- Open Support Tickets displayed in Admin App
- Set who receives admin news

---

#### 2021-02-18

**Added**

- Show/Hide Inactive Users button on My Users page
- Count of users on My Users page

---

#### 2021-02-16

**Added**

- Last logins details of users added to export list

**Updated**

- User exports process changed to accommodate last logins
- Subscription IDs in user export replaced with subscription names
- Improvements to table styling within the app

---

#### 2021-01-28

**Added**

- Add Sametime subscriptions to Organisation Users

---

#### 2021-01-04

**Added**

- Added access to App Registration and Mobile Administration to the console

---

#### 2020-12-03

**Added**

- User pages include last login details for the following services: Connections Web, Connections Mobile, Connections Desktop Connector

---

#### 2020-10-29

**Added**

- Warning messages in user page outlining inactive or active with no Connections or run out of subscription licenses
- Get Admin News Field

**Updated**

- Updates to users list after edits/subscription changes
- Redirect to user page after creation
- Improved error handling
- Subscription selector permanently on user page, disabled if cannot add subscriptions with info box explaining reason

---

#### 2020-10-15

**Added**

- Latest Changes Documentation
- Links to the Admin Console Documentation and Latest Changes page

**Updated**

- Better field validation on user creation
- Inactive Users are filtered out by default on the users page
- User ids moved from list to the user page

---

#### 2020-09-23

**Added**

- Add and remove guest subscriptions on visitors

---

#### 2020-09-11

**Added**

- Revoke subscriptions from users has been restored

---

#### 2020-08-18

**Added**

- Export list of users in a .csv file

**Updated**

- Default File Quota 50GB rather than 500MB

**Fixed**

- Fix for user search that was displaying 36 subscriptions instead of 1

---

#### 2020-07-31

**Removed**

- Revoke subscriptions has been removed temporarily and will be restored once known issues are resolved
