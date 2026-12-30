-- Synthetic conversations for the OpenShop demo, loaded there in place of seed.sql.
-- The shop, the products and the orders match that demo's storefront and Returns.
INSERT INTO contacts (id, org_id, channel, handle, name, profile_name, created_at) VALUES
 ('demo-sander', 'demo', 'email', 'sander@example.nl', 'Sander de Vries', 'Sander', strftime('%Y-%m-%dT%H:%M:%fZ','now','-10 days')),
 ('demo-alex', 'demo', 'whatsapp', '+12125550101', 'Alex Morgan', 'Alex', strftime('%Y-%m-%dT%H:%M:%fZ','now','-1 day')),
 ('demo-sam', 'demo', 'telegram', 'sample_sam', 'Sam Taylor', 'Sam', strftime('%Y-%m-%dT%H:%M:%fZ','now','-5 days'));
INSERT INTO conversations (id, org_id, contact_id, channel, subject, status, unread, last_message_at, last_message_preview, assignee_id, assignee_name, created_at) VALUES
 ('thread-alex', 'demo', 'demo-alex', 'whatsapp', NULL, 'open', 1, strftime('%Y-%m-%dT%H:%M:%fZ','now','-15 minutes'), 'Can I still add a mug to my order? It has not shipped yet.', NULL, NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-1 day')),
 ('thread-sander', 'demo', 'demo-sander', 'email', 'Swap my hoodie for an XL', 'open', 0, strftime('%Y-%m-%dT%H:%M:%fZ','now','-4 hours'), 'Hi Sander, no problem. The exchange is approved and the return label follows today.', '00000000-0000-4000-8000-000000000001', 'You', strftime('%Y-%m-%dT%H:%M:%fZ','now','-5 hours')),
 ('thread-sam', 'demo', 'demo-sam', 'telegram', NULL, 'closed', 0, strftime('%Y-%m-%dT%H:%M:%fZ','now','-2 days','+10 minutes'), 'Good to hear. Enjoy it!', NULL, NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-5 days'));
INSERT INTO messages (id, org_id, conversation_id, kind, body, author_name, status, created_at) VALUES
 ('message-alex', 'demo', 'thread-alex', 'inbound', 'Can I still add a mug to my order? It has not shipped yet.', 'Alex Morgan', NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-15 minutes')),
 ('message-sander', 'demo', 'thread-sander', 'inbound', 'Hi, the Monolith hoodie from order #1049 is too tight in L. Can I swap it for an XL before the 14 days are up?', 'Sander de Vries', NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-5 hours')),
 ('message-sander-note', 'demo', 'thread-sander', 'comment', 'The exchange is in Returns as #1049-R1. Still to do: send the label.', 'You', NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-4 hours','-5 minutes')),
 ('message-sander-reply', 'demo', 'thread-sander', 'outbound', 'Hi Sander, no problem. The exchange is approved and the return label follows today.', 'You', 'sent', strftime('%Y-%m-%dT%H:%M:%fZ','now','-4 hours')),
 ('message-sam-1', 'demo', 'thread-sam', 'inbound', 'When will the Ripstop Field Tote get here?', 'Sam Taylor', NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-5 days')),
 ('message-sam-2', 'demo', 'thread-sam', 'outbound', 'It left our warehouse this morning, so in 2 to 5 working days.', 'You', 'sent', strftime('%Y-%m-%dT%H:%M:%fZ','now','-5 days','+20 minutes')),
 ('message-sam-3', 'demo', 'thread-sam', 'inbound', 'The tote arrived, thank you.', 'Sam Taylor', NULL, strftime('%Y-%m-%dT%H:%M:%fZ','now','-2 days')),
 ('message-sam-4', 'demo', 'thread-sam', 'outbound', 'Good to hear. Enjoy it!', 'You', 'sent', strftime('%Y-%m-%dT%H:%M:%fZ','now','-2 days','+10 minutes'));
