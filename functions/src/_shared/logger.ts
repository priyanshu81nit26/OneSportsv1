import { logger as fnLogger } from "firebase-functions/v2";

/**
 * Structured logging wrapper — never log PII (phone numbers, emails, payment
 * instrument details) or secrets. Pass only ids and enums as context.
 */
export const logger = {
  info: (message: string, context?: Record<string, unknown>) => fnLogger.info(message, context),
  warn: (message: string, context?: Record<string, unknown>) => fnLogger.warn(message, context),
  error: (message: string, context?: Record<string, unknown>) => fnLogger.error(message, context),
};
