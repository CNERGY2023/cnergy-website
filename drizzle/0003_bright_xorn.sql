CREATE TABLE `sensor_readings` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`sensor_id` integer NOT NULL,
	`timestamp` integer NOT NULL,
	`temperature` real,
	`humidity` real,
	`soil_moisture` real,
	`light_intensity` real,
	`ph_level` real,
	`npk_nitrogen` real,
	`npk_phosphorus` real,
	`npk_potassium` real,
	`battery_level` real,
	`created_at` integer NOT NULL,
	FOREIGN KEY (`sensor_id`) REFERENCES `sensors`(`id`) ON UPDATE no action ON DELETE no action
);
--> statement-breakpoint
CREATE TABLE `sensors` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`name` text NOT NULL,
	`location` text NOT NULL,
	`sensor_type` text NOT NULL,
	`status` text DEFAULT 'active' NOT NULL,
	`latitude` real NOT NULL,
	`longitude` real NOT NULL,
	`installation_date` integer NOT NULL,
	`last_reading_at` integer,
	`created_at` integer NOT NULL
);
