CREATE TABLE `audit_log` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`actor_email` text NOT NULL,
	`action` text NOT NULL,
	`entity_type` text NOT NULL,
	`entity_id` integer,
	`detail` text DEFAULT '' NOT NULL,
	`created_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE TABLE `availability` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`chef_id` integer NOT NULL,
	`event_date` text NOT NULL,
	`status` text DEFAULT 'available' NOT NULL
);
--> statement-breakpoint
CREATE TABLE `bookings` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`chef_id` integer NOT NULL,
	`customer_email` text NOT NULL,
	`event_date` text NOT NULL,
	`guests` integer NOT NULL,
	`total_cents` integer NOT NULL,
	`platform_fee_cents` integer NOT NULL,
	`chef_net_cents` integer NOT NULL,
	`status` text DEFAULT 'pending_payment' NOT NULL,
	`square_order_id` text,
	`square_payment_id` text,
	`payout_status` text DEFAULT 'unpaid' NOT NULL,
	`created_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE TABLE `chefs` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`name` text NOT NULL,
	`email` text NOT NULL,
	`city` text NOT NULL,
	`style` text NOT NULL,
	`bio` text DEFAULT '' NOT NULL,
	`price_per_guest` integer NOT NULL,
	`status` text DEFAULT 'pending' NOT NULL,
	`square_merchant_id` text,
	`rating` real DEFAULT 5 NOT NULL,
	`created_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `chefs_email_unique` ON `chefs` (`email`);--> statement-breakpoint
CREATE TABLE `inquiries` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`customer_email` text NOT NULL,
	`occasion` text NOT NULL,
	`event_date` text NOT NULL,
	`guests` integer NOT NULL,
	`location` text NOT NULL,
	`details` text DEFAULT '' NOT NULL,
	`status` text DEFAULT 'open' NOT NULL,
	`created_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
CREATE TABLE `messages` (
	`id` integer PRIMARY KEY AUTOINCREMENT NOT NULL,
	`booking_id` integer,
	`inquiry_id` integer,
	`sender_email` text NOT NULL,
	`recipient_email` text NOT NULL,
	`body` text NOT NULL,
	`read_at` text,
	`created_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL
);
--> statement-breakpoint
INSERT INTO `chefs` (`name`,`email`,`city`,`style`,`bio`,`price_per_guest`,`status`,`rating`) VALUES ('Mara Bell','mara@example.com','Lexington, KY','Modern Appalachian','Wood-fired menus rooted in Kentucky farms and changing seasons.',145,'approved',4.98);
--> statement-breakpoint
INSERT INTO `chefs` (`name`,`email`,`city`,`style`,`bio`,`price_per_guest`,`status`,`rating`) VALUES ('Andre Laurent','andre@example.com','Louisville, KY','French · New American','Elegant, relaxed dinner parties with polished restaurant technique.',175,'approved',5.0);
--> statement-breakpoint
INSERT INTO `chefs` (`name`,`email`,`city`,`style`,`bio`,`price_per_guest`,`status`,`rating`) VALUES ('Sofia Reyes','sofia@example.com','Cincinnati, OH','Latin Mediterranean','Bright, generous food made for lively tables and shared moments.',130,'approved',4.96);
--> statement-breakpoint
INSERT INTO `bookings` (`chef_id`,`customer_email`,`event_date`,`guests`,`total_cents`,`platform_fee_cents`,`chef_net_cents`,`status`,`payout_status`) VALUES (3,'sample@nomad.local','2026-09-12',8,124800,9984,114816,'confirmed','unpaid');
