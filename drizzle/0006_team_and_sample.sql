ALTER TABLE "employees" ADD COLUMN "show_on_website" boolean DEFAULT false NOT NULL;--> statement-breakpoint
ALTER TABLE "employees" ADD COLUMN "photo_url" text;--> statement-breakpoint
ALTER TABLE "employees" ADD COLUMN "bio" text;