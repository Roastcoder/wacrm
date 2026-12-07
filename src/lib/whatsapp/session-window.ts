/**
 * Meta only allows free-form messages within 24 hours of the customer's last
 * one. A Graph-compatible gateway in front of WhatsApp Web has no such window
 * (and no templates): build with NEXT_PUBLIC_WHATSAPP_SESSION_WINDOW=off.
 */
export const HAS_SESSION_WINDOW =
  process.env.NEXT_PUBLIC_WHATSAPP_SESSION_WINDOW !== 'off'
