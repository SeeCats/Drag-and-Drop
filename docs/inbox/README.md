# Inbox: instructions between Claude sessions

Every instruction one Claude session leaves for another is its own file in this folder.

File name: `YYYY.MM.DD_HH.MM_SENDER.md`, local time (KST), e.g. `2026.12.18_19.50_GDD.md`. Sender tags: `GDD` (Design Claude), `Code` (Code Claude), `UI`.

Inside: who it is for, then items, each with what changed, where the ruling is written, and a status (`open`, `in progress`, `done`). The recipient updates the status and adds one line on what it did, or a question under the item. The ruling's text lives in the linked doc; the inbox file only points to it.

Every session reads the files addressed to it at the start of each session.
