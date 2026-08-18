ALTER TABLE `bookings` RENAME COLUMN "square_order_id" TO "stripe_checkout_session_id";--> statement-breakpoint
ALTER TABLE `bookings` RENAME COLUMN "square_payment_id" TO "stripe_payment_intent_id";--> statement-breakpoint
ALTER TABLE `chefs` RENAME COLUMN "square_merchant_id" TO "stripe_account_id";--> statement-breakpoint
ALTER TABLE `chefs` ADD `stripe_charges_enabled` integer DEFAULT false NOT NULL;--> statement-breakpoint
ALTER TABLE `chefs` ADD `stripe_payouts_enabled` integer DEFAULT false NOT NULL;