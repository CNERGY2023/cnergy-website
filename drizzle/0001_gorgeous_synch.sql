CREATE TABLE `research_panel_applications` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`location` text NOT NULL,
	`employment_status` text NOT NULL,
	`employment_status_other` text,
	`sector_field` text NOT NULL,
	`sector_field_other` text,
	`english_proficiency` text NOT NULL,
	`full_name` text NOT NULL,
	`email` text NOT NULL,
	`organization` text,
	`role` text,
	`consent` text NOT NULL,
	`additional_comments` text,
	`created_at` text NOT NULL
);
