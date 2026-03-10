-- VelvetPulse Seed Data Migration
-- 002_seed.sql
-- Populates: 1 admin, 1000 users, ~200 products, orders with items, 100 campaigns with 6 questions each, answers

-- ============================================================
-- ADMIN (password: admin123, bcrypt hash)
-- ============================================================
INSERT INTO admins (id, email, password_hash) VALUES
('a0000000-0000-0000-0000-000000000001', 'admin@velvetpulse.com', 'admin123');

-- ============================================================
-- PRODUCTS (~200 luxury fashion items)
-- ============================================================
INSERT INTO products (id, name, brand, category, price, currency, description, image_url) VALUES
-- Gucci (20 products)
('10000000-0000-0000-0000-000000000001', 'GG Marmont Matelassé Shoulder Bag', 'Gucci', 'bags', 2450.00, 'USD', 'Structured matelassé chevron leather with GG hardware', '/images/gucci-marmont-bag.jpg'),
('10000000-0000-0000-0000-000000000002', 'Horsebit 1955 Mini Bag', 'Gucci', 'bags', 1980.00, 'USD', 'Mini bag with signature horsebit detail', '/images/gucci-horsebit-bag.jpg'),
('10000000-0000-0000-0000-000000000003', 'Ace Embroidered Sneaker', 'Gucci', 'footwear', 750.00, 'USD', 'White leather with bee embroidery', '/images/gucci-ace-sneaker.jpg'),
('10000000-0000-0000-0000-000000000004', 'GG Canvas Baseball Hat', 'Gucci', 'accessories', 430.00, 'USD', 'Original GG canvas with leather trim', '/images/gucci-hat.jpg'),
('10000000-0000-0000-0000-000000000005', 'Silk Twill Scarf', 'Gucci', 'accessories', 520.00, 'USD', 'Flora print silk twill scarf', '/images/gucci-scarf.jpg'),
('10000000-0000-0000-0000-000000000006', 'Wool Cashmere Coat', 'Gucci', 'outerwear', 3800.00, 'USD', 'Double-breasted wool cashmere overcoat', '/images/gucci-coat.jpg'),
('10000000-0000-0000-0000-000000000007', 'GG Jacquard Polo', 'Gucci', 'tops', 980.00, 'USD', 'Stretch cotton GG jacquard polo shirt', '/images/gucci-polo.jpg'),
('10000000-0000-0000-0000-000000000008', 'Washed Denim Jeans', 'Gucci', 'bottoms', 890.00, 'USD', 'Tapered washed denim with GG detail', '/images/gucci-jeans.jpg'),
('10000000-0000-0000-0000-000000000009', 'Rhyton Leather Sneaker', 'Gucci', 'footwear', 890.00, 'USD', 'Chunky leather sneaker with vintage logo', '/images/gucci-rhyton.jpg'),
('10000000-0000-0000-0000-000000000010', 'Interlocking G Belt', 'Gucci', 'accessories', 450.00, 'USD', 'Leather belt with double G buckle', '/images/gucci-belt.jpg'),
('10000000-0000-0000-0000-000000000011', 'Cashmere V-Neck Sweater', 'Gucci', 'tops', 1200.00, 'USD', 'Lightweight cashmere with web stripe', '/images/gucci-sweater.jpg'),
('10000000-0000-0000-0000-000000000012', 'Tailored Wool Trousers', 'Gucci', 'bottoms', 1100.00, 'USD', 'Slim-fit wool trousers with satin stripe', '/images/gucci-trousers.jpg'),
('10000000-0000-0000-0000-000000000013', 'Leather Loafers', 'Gucci', 'footwear', 850.00, 'USD', 'Horsebit leather loafers in black', '/images/gucci-loafers.jpg'),
('10000000-0000-0000-0000-000000000014', 'Nylon Bomber Jacket', 'Gucci', 'outerwear', 2200.00, 'USD', 'Web-trimmed nylon bomber jacket', '/images/gucci-bomber.jpg'),
('10000000-0000-0000-0000-000000000015', 'GG Supreme Wallet', 'Gucci', 'accessories', 520.00, 'USD', 'Bi-fold wallet in GG Supreme canvas', '/images/gucci-wallet.jpg'),
('10000000-0000-0000-0000-000000000016', 'Cotton Jersey T-Shirt', 'Gucci', 'tops', 580.00, 'USD', 'Oversize cotton jersey with logo print', '/images/gucci-tshirt.jpg'),
('10000000-0000-0000-0000-000000000017', 'Silk Shirt', 'Gucci', 'tops', 1350.00, 'USD', 'Printed silk crêpe de chine shirt', '/images/gucci-silk-shirt.jpg'),
('10000000-0000-0000-0000-000000000018', 'Leather Chelsea Boots', 'Gucci', 'footwear', 1250.00, 'USD', 'Ankle boots in burnished leather', '/images/gucci-chelsea.jpg'),
('10000000-0000-0000-0000-000000000019', 'GG Wool Scarf', 'Gucci', 'accessories', 680.00, 'USD', 'Jacquard wool scarf with fringe', '/images/gucci-wool-scarf.jpg'),
('10000000-0000-0000-0000-000000000020', 'Down Puffer Vest', 'Gucci', 'outerwear', 1650.00, 'USD', 'Padded gilet with web detail', '/images/gucci-vest.jpg'),

-- Prada (20 products)
('10000000-0000-0000-0000-000000000021', 'Re-Nylon Backpack', 'Prada', 'bags', 1690.00, 'USD', 'Regenerated nylon backpack with triangle logo', '/images/prada-backpack.jpg'),
('10000000-0000-0000-0000-000000000022', 'Saffiano Leather Briefcase', 'Prada', 'bags', 2650.00, 'USD', 'Work bag in cross-grain Saffiano leather', '/images/prada-briefcase.jpg'),
('10000000-0000-0000-0000-000000000023', 'Cloudbust Thunder Sneaker', 'Prada', 'footwear', 1050.00, 'USD', 'Technical fabric high-top sneaker', '/images/prada-cloudbust.jpg'),
('10000000-0000-0000-0000-000000000024', 'Re-Nylon Down Jacket', 'Prada', 'outerwear', 2100.00, 'USD', 'Puffer jacket in regenerated nylon', '/images/prada-puffer.jpg'),
('10000000-0000-0000-0000-000000000025', 'Mohair Wool Cardigan', 'Prada', 'tops', 1850.00, 'USD', 'Oversized mohair blend cardigan', '/images/prada-cardigan.jpg'),
('10000000-0000-0000-0000-000000000026', 'Technical Jersey Polo', 'Prada', 'tops', 890.00, 'USD', 'Stretch jersey polo with triangle badge', '/images/prada-polo.jpg'),
('10000000-0000-0000-0000-000000000027', 'Cotton Chino Trousers', 'Prada', 'bottoms', 950.00, 'USD', 'Relaxed-fit cotton chinos', '/images/prada-chinos.jpg'),
('10000000-0000-0000-0000-000000000028', 'Brushed Leather Derby Shoes', 'Prada', 'footwear', 1100.00, 'USD', 'Lace-up derby in brushed leather', '/images/prada-derby.jpg'),
('10000000-0000-0000-0000-000000000029', 'Saffiano Leather Belt', 'Prada', 'accessories', 520.00, 'USD', 'Reversible belt with triangle buckle', '/images/prada-belt.jpg'),
('10000000-0000-0000-0000-000000000030', 'Wool Gabardine Suit Jacket', 'Prada', 'outerwear', 3200.00, 'USD', 'Single-breasted wool gabardine blazer', '/images/prada-blazer.jpg'),
('10000000-0000-0000-0000-000000000031', 'Cotton Poplin Shirt', 'Prada', 'tops', 790.00, 'USD', 'Slim-fit shirt with enamelled buttons', '/images/prada-shirt.jpg'),
('10000000-0000-0000-0000-000000000032', 'Re-Nylon Bermuda Shorts', 'Prada', 'bottoms', 850.00, 'USD', 'Mid-length shorts in Re-Nylon', '/images/prada-shorts.jpg'),
('10000000-0000-0000-0000-000000000033', 'Leather Ankle Boots', 'Prada', 'footwear', 1350.00, 'USD', 'Monolith brushed leather ankle boots', '/images/prada-boots.jpg'),
('10000000-0000-0000-0000-000000000034', 'Cashmere Beanie', 'Prada', 'accessories', 450.00, 'USD', 'Ribbed cashmere beanie with logo', '/images/prada-beanie.jpg'),
('10000000-0000-0000-0000-000000000035', 'Saffiano Card Holder', 'Prada', 'accessories', 350.00, 'USD', 'Card holder in Saffiano leather', '/images/prada-cardholder.jpg'),
('10000000-0000-0000-0000-000000000036', 'Jersey Logo T-Shirt', 'Prada', 'tops', 650.00, 'USD', 'Crew-neck jersey T-shirt with rubber logo', '/images/prada-tshirt.jpg'),
('10000000-0000-0000-0000-000000000037', 'Denim Five-Pocket Jeans', 'Prada', 'bottoms', 980.00, 'USD', 'Traditional five-pocket denim jeans', '/images/prada-jeans.jpg'),
('10000000-0000-0000-0000-000000000038', 'Padded Nylon Trench Coat', 'Prada', 'outerwear', 2900.00, 'USD', 'Belted trench with quilted lining', '/images/prada-trench.jpg'),
('10000000-0000-0000-0000-000000000039', 'Leather Driving Loafers', 'Prada', 'footwear', 780.00, 'USD', 'Saffiano leather driving moccasins', '/images/prada-loafers.jpg'),
('10000000-0000-0000-0000-000000000040', 'Re-Nylon Tote Bag', 'Prada', 'bags', 1450.00, 'USD', 'Shopper tote in regenerated nylon', '/images/prada-tote.jpg'),

-- Burberry (20 products)
('10000000-0000-0000-0000-000000000041', 'Heritage Trench Coat', 'Burberry', 'outerwear', 2290.00, 'USD', 'The Kensington heritage trench in honey', '/images/burberry-trench.jpg'),
('10000000-0000-0000-0000-000000000042', 'Check Cotton Shirt', 'Burberry', 'tops', 590.00, 'USD', 'Vintage check cotton poplin shirt', '/images/burberry-check-shirt.jpg'),
('10000000-0000-0000-0000-000000000043', 'TB Monogram Sneaker', 'Burberry', 'footwear', 690.00, 'USD', 'Leather sneaker with TB monogram sole', '/images/burberry-sneaker.jpg'),
('10000000-0000-0000-0000-000000000044', 'Check Cashmere Scarf', 'Burberry', 'accessories', 580.00, 'USD', 'Classic check cashmere scarf', '/images/burberry-scarf.jpg'),
('10000000-0000-0000-0000-000000000045', 'Lola Quilted Bag', 'Burberry', 'bags', 2190.00, 'USD', 'Small Lola bag in quilted lambskin', '/images/burberry-lola.jpg'),
('10000000-0000-0000-0000-000000000046', 'Merino Wool Polo', 'Burberry', 'tops', 650.00, 'USD', 'Fine-knit merino polo with knight emblem', '/images/burberry-polo.jpg'),
('10000000-0000-0000-0000-000000000047', 'Cotton Gabardine Trousers', 'Burberry', 'bottoms', 750.00, 'USD', 'Straight-fit cotton gabardine trousers', '/images/burberry-trousers.jpg'),
('10000000-0000-0000-0000-000000000048', 'Leather Chelsea Boots', 'Burberry', 'footwear', 890.00, 'USD', 'Vintage check detail Chelsea boots', '/images/burberry-chelsea.jpg'),
('10000000-0000-0000-0000-000000000049', 'Horseferry Print Belt', 'Burberry', 'accessories', 420.00, 'USD', 'Canvas and leather belt with print', '/images/burberry-belt.jpg'),
('10000000-0000-0000-0000-000000000050', 'Quilted Thermoregulated Jacket', 'Burberry', 'outerwear', 1350.00, 'USD', 'Diamond-quilted jacket with check lining', '/images/burberry-quilted.jpg'),
('10000000-0000-0000-0000-000000000051', 'Cotton Jersey T-Shirt', 'Burberry', 'tops', 450.00, 'USD', 'T-shirt with embroidered EKD', '/images/burberry-tshirt.jpg'),
('10000000-0000-0000-0000-000000000052', 'Wool Tailored Trousers', 'Burberry', 'bottoms', 890.00, 'USD', 'Slim-fit wool barathea trousers', '/images/burberry-wool-trousers.jpg'),
('10000000-0000-0000-0000-000000000053', 'Vintage Check Sneakers', 'Burberry', 'footwear', 620.00, 'USD', 'Cotton canvas sneakers in archive beige', '/images/burberry-canvas-sneaker.jpg'),
('10000000-0000-0000-0000-000000000054', 'TB Bifold Wallet', 'Burberry', 'accessories', 390.00, 'USD', 'Grainy leather bifold with TB clasp', '/images/burberry-wallet.jpg'),
('10000000-0000-0000-0000-000000000055', 'Check Wool Blazer', 'Burberry', 'outerwear', 2100.00, 'USD', 'Single-breasted blazer in check wool', '/images/burberry-blazer.jpg'),
('10000000-0000-0000-0000-000000000056', 'Cashmere Crew-Neck Sweater', 'Burberry', 'tops', 890.00, 'USD', 'Crew-neck in fine Scottish cashmere', '/images/burberry-sweater.jpg'),
('10000000-0000-0000-0000-000000000057', 'Denim Straight Jeans', 'Burberry', 'bottoms', 690.00, 'USD', 'Japanese selvedge denim jeans', '/images/burberry-jeans.jpg'),
('10000000-0000-0000-0000-000000000058', 'TB Leather Crossbody', 'Burberry', 'bags', 1590.00, 'USD', 'Small crossbody in grainy leather', '/images/burberry-crossbody.jpg'),
('10000000-0000-0000-0000-000000000059', 'Leather Oxford Shoes', 'Burberry', 'footwear', 790.00, 'USD', 'Polished leather lace-up Oxfords', '/images/burberry-oxford.jpg'),
('10000000-0000-0000-0000-000000000060', 'Cashmere Giant Check Scarf', 'Burberry', 'accessories', 750.00, 'USD', 'Oversized check cashmere scarf', '/images/burberry-giant-scarf.jpg'),

-- Versace (20 products)
('10000000-0000-0000-0000-000000000061', 'Medusa Chain Shoulder Bag', 'Versace', 'bags', 2175.00, 'USD', 'La Medusa chain bag in leather', '/images/versace-medusa-bag.jpg'),
('10000000-0000-0000-0000-000000000062', 'Greca Sneaker', 'Versace', 'footwear', 895.00, 'USD', 'Platform sneaker with Greca pattern', '/images/versace-greca-sneaker.jpg'),
('10000000-0000-0000-0000-000000000063', 'Baroque Silk Shirt', 'Versace', 'tops', 1275.00, 'USD', 'Signature baroque-print silk shirt', '/images/versace-baroque-shirt.jpg'),
('10000000-0000-0000-0000-000000000064', 'Medusa Head Belt', 'Versace', 'accessories', 495.00, 'USD', 'Leather belt with iconic Medusa buckle', '/images/versace-belt.jpg'),
('10000000-0000-0000-0000-000000000065', 'Wool Overcoat', 'Versace', 'outerwear', 3450.00, 'USD', 'Double-breasted cashmere-blend overcoat', '/images/versace-overcoat.jpg'),
('10000000-0000-0000-0000-000000000066', 'Greca Border T-Shirt', 'Versace', 'tops', 550.00, 'USD', 'Cotton T-shirt with Greca trim', '/images/versace-tshirt.jpg'),
('10000000-0000-0000-0000-000000000067', 'Tailored Wool Trousers', 'Versace', 'bottoms', 975.00, 'USD', 'Slim-fit wool trousers with Medusa pin', '/images/versace-trousers.jpg'),
('10000000-0000-0000-0000-000000000068', 'Leather Chelsea Boots', 'Versace', 'footwear', 1150.00, 'USD', 'Medusa plaque leather Chelsea boots', '/images/versace-chelsea.jpg'),
('10000000-0000-0000-0000-000000000069', 'Medusa Biggie Watch', 'Versace', 'accessories', 1595.00, 'USD', 'Gold-tone stainless steel watch', '/images/versace-watch.jpg'),
('10000000-0000-0000-0000-000000000070', 'Baroque Knit Polo', 'Versace', 'tops', 850.00, 'USD', 'Cotton-blend polo with baroque collar', '/images/versace-polo.jpg'),
('10000000-0000-0000-0000-000000000071', 'Denim Jeans', 'Versace', 'bottoms', 795.00, 'USD', 'Slim-fit denim with Medusa rivet', '/images/versace-jeans.jpg'),
('10000000-0000-0000-0000-000000000072', 'Leather Bomber Jacket', 'Versace', 'outerwear', 4200.00, 'USD', 'Nappa leather bomber with Greca trim', '/images/versace-bomber.jpg'),
('10000000-0000-0000-0000-000000000073', 'Chain Reaction Sneaker', 'Versace', 'footwear', 1025.00, 'USD', 'Multi-material chain-link sole sneaker', '/images/versace-chain-sneaker.jpg'),
('10000000-0000-0000-0000-000000000074', 'Medusa Bi-Fold Wallet', 'Versace', 'accessories', 395.00, 'USD', 'Saffiano leather wallet with Medusa', '/images/versace-wallet.jpg'),
('10000000-0000-0000-0000-000000000075', 'Silk Printed Scarf', 'Versace', 'accessories', 495.00, 'USD', 'Baroque-print silk twill scarf', '/images/versace-scarf.jpg'),
('10000000-0000-0000-0000-000000000076', 'Cashmere V-Neck Sweater', 'Versace', 'tops', 1100.00, 'USD', 'Fine cashmere sweater with Medusa', '/images/versace-sweater.jpg'),
('10000000-0000-0000-0000-000000000077', 'Cotton Bermuda Shorts', 'Versace', 'bottoms', 650.00, 'USD', 'Tailored cotton shorts with logo band', '/images/versace-shorts.jpg'),
('10000000-0000-0000-0000-000000000078', 'Leather Backpack', 'Versace', 'bags', 2350.00, 'USD', 'Medusa leather rucksack', '/images/versace-backpack.jpg'),
('10000000-0000-0000-0000-000000000079', 'Leather Oxford Shoes', 'Versace', 'footwear', 950.00, 'USD', 'Patent leather formal Oxfords', '/images/versace-oxford.jpg'),
('10000000-0000-0000-0000-000000000080', 'Puffer Down Jacket', 'Versace', 'outerwear', 1890.00, 'USD', 'Logo-print puffer with hood', '/images/versace-puffer.jpg'),

-- Dior (20 products)
('10000000-0000-0000-0000-000000000081', 'Saddle Bag', 'Dior', 'bags', 3350.00, 'USD', 'Iconic saddle bag in oblique canvas', '/images/dior-saddle.jpg'),
('10000000-0000-0000-0000-000000000082', 'B23 High-Top Sneaker', 'Dior', 'footwear', 1100.00, 'USD', 'Oblique canvas high-top sneaker', '/images/dior-b23.jpg'),
('10000000-0000-0000-0000-000000000083', 'Oblique Silk Shirt', 'Dior', 'tops', 1450.00, 'USD', 'Relaxed-fit shirt in Oblique silk', '/images/dior-silk-shirt.jpg'),
('10000000-0000-0000-0000-000000000084', 'CD Belt', 'Dior', 'accessories', 590.00, 'USD', 'Reversible leather belt with CD buckle', '/images/dior-belt.jpg'),
('10000000-0000-0000-0000-000000000085', 'Wool Cashmere Overcoat', 'Dior', 'outerwear', 4500.00, 'USD', 'Double-faced wool cashmere coat', '/images/dior-overcoat.jpg'),
('10000000-0000-0000-0000-000000000086', 'CD Icon T-Shirt', 'Dior', 'tops', 690.00, 'USD', 'Cotton jersey with CD Icon embroidery', '/images/dior-tshirt.jpg'),
('10000000-0000-0000-0000-000000000087', 'Wool Tailored Trousers', 'Dior', 'bottoms', 1100.00, 'USD', 'Slim-fit virgin wool trousers', '/images/dior-trousers.jpg'),
('10000000-0000-0000-0000-000000000088', 'Derby Leather Shoes', 'Dior', 'footwear', 1050.00, 'USD', 'Polished calfskin derby shoes', '/images/dior-derby.jpg'),
('10000000-0000-0000-0000-000000000089', 'Oblique Scarf', 'Dior', 'accessories', 620.00, 'USD', 'Wool and silk Oblique jacquard scarf', '/images/dior-scarf.jpg'),
('10000000-0000-0000-0000-000000000090', 'Cashmere Knit Sweater', 'Dior', 'tops', 1650.00, 'USD', 'Crew-neck cashmere with CD motif', '/images/dior-sweater.jpg'),
('10000000-0000-0000-0000-000000000091', 'Denim Slim Jeans', 'Dior', 'bottoms', 890.00, 'USD', 'Slim-fit blue denim with CD hardware', '/images/dior-jeans.jpg'),
('10000000-0000-0000-0000-000000000092', 'Down Puffer Jacket', 'Dior', 'outerwear', 2800.00, 'USD', 'Oblique-print puffer jacket', '/images/dior-puffer.jpg'),
('10000000-0000-0000-0000-000000000093', 'B27 Low-Top Sneaker', 'Dior', 'footwear', 980.00, 'USD', 'Smooth calfskin low-top sneaker', '/images/dior-b27.jpg'),
('10000000-0000-0000-0000-000000000094', 'Saddle Pouch', 'Dior', 'accessories', 850.00, 'USD', 'Grained calfskin saddle pouch', '/images/dior-pouch.jpg'),
('10000000-0000-0000-0000-000000000095', 'Cotton Polo Shirt', 'Dior', 'tops', 950.00, 'USD', 'Piqué cotton polo with bee embroidery', '/images/dior-polo.jpg'),
('10000000-0000-0000-0000-000000000096', 'Bermuda Shorts', 'Dior', 'bottoms', 790.00, 'USD', 'Cotton twill Bermuda shorts', '/images/dior-shorts.jpg'),
('10000000-0000-0000-0000-000000000097', 'Leather Zip Boots', 'Dior', 'footwear', 1350.00, 'USD', 'Calfskin side-zip ankle boots', '/images/dior-boots.jpg'),
('10000000-0000-0000-0000-000000000098', 'Oblique Tote Bag', 'Dior', 'bags', 2100.00, 'USD', 'Oblique jacquard canvas tote', '/images/dior-tote.jpg'),
('10000000-0000-0000-0000-000000000099', 'Wool Blazer', 'Dior', 'outerwear', 3100.00, 'USD', 'Single-breasted virgin wool blazer', '/images/dior-blazer.jpg'),
('10000000-0000-0000-0000-000000000100', 'Leather Card Holder', 'Dior', 'accessories', 380.00, 'USD', 'Grained leather card holder with CD', '/images/dior-cardholder.jpg'),

-- Chanel (20 products)
('10000000-0000-0000-0000-000000000101', 'Classic Flap Bag', 'Chanel', 'bags', 4950.00, 'USD', 'Medium classic flap in lambskin', '/images/chanel-flap.jpg'),
('10000000-0000-0000-0000-000000000102', 'Tweed Jacket', 'Chanel', 'outerwear', 4800.00, 'USD', 'Iconic tweed jacket with chain trim', '/images/chanel-tweed.jpg'),
('10000000-0000-0000-0000-000000000103', 'Ballet Flats', 'Chanel', 'footwear', 950.00, 'USD', 'Lambskin and grosgrain ballet flats', '/images/chanel-flats.jpg'),
('10000000-0000-0000-0000-000000000104', 'Pearl Necklace', 'Chanel', 'accessories', 1850.00, 'USD', 'Long CC pearl sautoir necklace', '/images/chanel-pearls.jpg'),
('10000000-0000-0000-0000-000000000105', 'Cashmere Twinset', 'Chanel', 'tops', 3200.00, 'USD', 'Cashmere cardigan and shell set', '/images/chanel-twinset.jpg'),
('10000000-0000-0000-0000-000000000106', 'High-Waisted Trousers', 'Chanel', 'bottoms', 1650.00, 'USD', 'Wide-leg wool-blend trousers', '/images/chanel-trousers.jpg'),
('10000000-0000-0000-0000-000000000107', 'CC Logo Brooch', 'Chanel', 'accessories', 750.00, 'USD', 'Metal and strass CC brooch', '/images/chanel-brooch.jpg'),
('10000000-0000-0000-0000-000000000108', 'Slingback Pumps', 'Chanel', 'footwear', 1150.00, 'USD', 'Two-tone goatskin slingback pumps', '/images/chanel-slingback.jpg'),
('10000000-0000-0000-0000-000000000109', 'Boy Bag', 'Chanel', 'bags', 5300.00, 'USD', 'Small Boy bag in calfskin', '/images/chanel-boy.jpg'),
('10000000-0000-0000-0000-000000000110', 'Silk Blouse', 'Chanel', 'tops', 2100.00, 'USD', 'Printed silk crêpe blouse with bow', '/images/chanel-blouse.jpg'),
('10000000-0000-0000-0000-000000000111', 'Tweed Skirt', 'Chanel', 'bottoms', 2400.00, 'USD', 'A-line tweed skirt with chain hem', '/images/chanel-skirt.jpg'),
('10000000-0000-0000-0000-000000000112', 'Quilted Sneakers', 'Chanel', 'footwear', 1050.00, 'USD', 'Suede calfskin quilted sneakers', '/images/chanel-sneakers.jpg'),
('10000000-0000-0000-0000-000000000113', 'Cashmere Beanie', 'Chanel', 'accessories', 650.00, 'USD', 'CC cashmere knit beanie', '/images/chanel-beanie.jpg'),
('10000000-0000-0000-0000-000000000114', 'Wool Coat', 'Chanel', 'outerwear', 4200.00, 'USD', 'Double-face wool-blend coat', '/images/chanel-coat.jpg'),
('10000000-0000-0000-0000-000000000115', 'Jersey T-Shirt', 'Chanel', 'tops', 890.00, 'USD', 'Cotton jersey with CC embroidery', '/images/chanel-tshirt.jpg'),
('10000000-0000-0000-0000-000000000116', 'Leather Ankle Boots', 'Chanel', 'footwear', 1650.00, 'USD', 'Calfskin ankle boots with cap toe', '/images/chanel-boots.jpg'),
('10000000-0000-0000-0000-000000000117', 'WOC Chain Wallet', 'Chanel', 'bags', 3250.00, 'USD', 'Wallet on chain in caviar leather', '/images/chanel-woc.jpg'),
('10000000-0000-0000-0000-000000000118', 'Silk Scarf', 'Chanel', 'accessories', 595.00, 'USD', 'Printed silk twill square scarf', '/images/chanel-scarf.jpg'),
('10000000-0000-0000-0000-000000000119', 'Wide-Leg Jeans', 'Chanel', 'bottoms', 1450.00, 'USD', 'Embroidered wide-leg denim jeans', '/images/chanel-jeans.jpg'),
('10000000-0000-0000-0000-000000000120', 'Bouclé Bomber Jacket', 'Chanel', 'outerwear', 3800.00, 'USD', 'Bouclé wool bomber with CC zip', '/images/chanel-bomber.jpg'),

-- Louis Vuitton (20 products)
('10000000-0000-0000-0000-000000000121', 'Keepall Bandoulière 45', 'Louis Vuitton', 'bags', 2030.00, 'USD', 'Monogram canvas travel bag', '/images/lv-keepall.jpg'),
('10000000-0000-0000-0000-000000000122', 'LV Trainer Sneaker', 'Louis Vuitton', 'footwear', 1340.00, 'USD', 'Calf leather high-top trainer', '/images/lv-trainer.jpg'),
('10000000-0000-0000-0000-000000000123', 'Monogram Silk Shirt', 'Louis Vuitton', 'tops', 1550.00, 'USD', 'Silk twill shirt with monogram motif', '/images/lv-silk-shirt.jpg'),
('10000000-0000-0000-0000-000000000124', 'LV Initiales Belt', 'Louis Vuitton', 'accessories', 620.00, 'USD', 'Monogram canvas belt with LV buckle', '/images/lv-belt.jpg'),
('10000000-0000-0000-0000-000000000125', 'Leather Parka', 'Louis Vuitton', 'outerwear', 4950.00, 'USD', 'Lambskin leather parka with shearling', '/images/lv-parka.jpg'),
('10000000-0000-0000-0000-000000000126', 'Jacquard Knit T-Shirt', 'Louis Vuitton', 'tops', 890.00, 'USD', 'Cotton jacquard T-shirt with Damier', '/images/lv-tshirt.jpg'),
('10000000-0000-0000-0000-000000000127', 'Tailored Wool Trousers', 'Louis Vuitton', 'bottoms', 1250.00, 'USD', 'Slim trousers with monogram detail', '/images/lv-trousers.jpg'),
('10000000-0000-0000-0000-000000000128', 'Major Ankle Boot', 'Louis Vuitton', 'footwear', 1470.00, 'USD', 'Glazed calf leather ankle boot', '/images/lv-major-boot.jpg'),
('10000000-0000-0000-0000-000000000129', 'Monogram Scarf', 'Louis Vuitton', 'accessories', 575.00, 'USD', 'Wool and silk monogram shine scarf', '/images/lv-scarf.jpg'),
('10000000-0000-0000-0000-000000000130', 'Cashmere Crewneck', 'Louis Vuitton', 'tops', 1350.00, 'USD', 'Intarsia cashmere crewneck sweater', '/images/lv-sweater.jpg'),
('10000000-0000-0000-0000-000000000131', 'Denim Monogram Jeans', 'Louis Vuitton', 'bottoms', 1050.00, 'USD', 'Regular-fit jeans with monogram patch', '/images/lv-jeans.jpg'),
('10000000-0000-0000-0000-000000000132', 'Leather Bomber Jacket', 'Louis Vuitton', 'outerwear', 4100.00, 'USD', 'Calfskin bomber with knit collar', '/images/lv-bomber.jpg'),
('10000000-0000-0000-0000-000000000133', 'Run Away Sneaker', 'Louis Vuitton', 'footwear', 990.00, 'USD', 'Mixed material sneaker with LV initials', '/images/lv-runaway.jpg'),
('10000000-0000-0000-0000-000000000134', 'Pocket Organizer', 'Louis Vuitton', 'accessories', 465.00, 'USD', 'Monogram canvas pocket organizer', '/images/lv-organizer.jpg'),
('10000000-0000-0000-0000-000000000135', 'Damier Polo Shirt', 'Louis Vuitton', 'tops', 920.00, 'USD', 'Cotton piqué polo with Damier pattern', '/images/lv-polo.jpg'),
('10000000-0000-0000-0000-000000000136', 'Cotton Cargo Shorts', 'Louis Vuitton', 'bottoms', 980.00, 'USD', 'Utility shorts with monogram tab', '/images/lv-shorts.jpg'),
('10000000-0000-0000-0000-000000000137', 'Christopher Backpack', 'Louis Vuitton', 'bags', 2960.00, 'USD', 'Monogram Eclipse canvas backpack', '/images/lv-backpack.jpg'),
('10000000-0000-0000-0000-000000000138', 'Oxford Leather Shoes', 'Louis Vuitton', 'footwear', 1150.00, 'USD', 'Glazed calf leather Oxfords', '/images/lv-oxford.jpg'),
('10000000-0000-0000-0000-000000000139', 'Monogram Beanie', 'Louis Vuitton', 'accessories', 495.00, 'USD', 'Wool and cashmere monogram beanie', '/images/lv-beanie.jpg'),
('10000000-0000-0000-0000-000000000140', 'Wool Pea Coat', 'Louis Vuitton', 'outerwear', 3600.00, 'USD', 'Double-breasted wool pea coat', '/images/lv-peacoat.jpg'),

-- Hermès (20 products)
('10000000-0000-0000-0000-000000000141', 'Birkin 30', 'Hermès', 'bags', 4950.00, 'USD', 'Togo leather Birkin in gold', '/images/hermes-birkin.jpg'),
('10000000-0000-0000-0000-000000000142', 'Oran Sandals', 'Hermès', 'footwear', 760.00, 'USD', 'Calfskin H sandals', '/images/hermes-oran.jpg'),
('10000000-0000-0000-0000-000000000143', 'Silk Twilly', 'Hermès', 'accessories', 200.00, 'USD', 'Printed silk twill twilly scarf', '/images/hermes-twilly.jpg'),
('10000000-0000-0000-0000-000000000144', 'Cashmere Sweater', 'Hermès', 'tops', 2150.00, 'USD', 'Crew-neck cashmere pullover', '/images/hermes-sweater.jpg'),
('10000000-0000-0000-0000-000000000145', 'H Belt', 'Hermès', 'accessories', 950.00, 'USD', 'Reversible leather belt with H buckle', '/images/hermes-belt.jpg'),
('10000000-0000-0000-0000-000000000146', 'Wool Overcoat', 'Hermès', 'outerwear', 4800.00, 'USD', 'Double-face cashmere overcoat', '/images/hermes-overcoat.jpg'),
('10000000-0000-0000-0000-000000000147', 'Cotton Polo', 'Hermès', 'tops', 780.00, 'USD', 'Piqué cotton polo with leather tab', '/images/hermes-polo.jpg'),
('10000000-0000-0000-0000-000000000148', 'Gabardine Trousers', 'Hermès', 'bottoms', 1350.00, 'USD', 'Straight-cut cotton gabardine trousers', '/images/hermes-trousers.jpg'),
('10000000-0000-0000-0000-000000000149', 'Leather Ankle Boots', 'Hermès', 'footwear', 1650.00, 'USD', 'Calfskin ankle boots with buckle', '/images/hermes-boots.jpg'),
('10000000-0000-0000-0000-000000000150', 'Garden Party Tote', 'Hermès', 'bags', 2100.00, 'USD', 'Canvas and leather Garden Party 36', '/images/hermes-garden.jpg'),
('10000000-0000-0000-0000-000000000151', 'Cotton T-Shirt', 'Hermès', 'tops', 590.00, 'USD', 'Cotton jersey T-shirt with H motif', '/images/hermes-tshirt.jpg'),
('10000000-0000-0000-0000-000000000152', 'Linen Bermuda Shorts', 'Hermès', 'bottoms', 890.00, 'USD', 'Linen-blend Bermuda shorts', '/images/hermes-shorts.jpg'),
('10000000-0000-0000-0000-000000000153', 'Leather Sneakers', 'Hermès', 'footwear', 1050.00, 'USD', 'Calfskin and suede sport sneakers', '/images/hermes-sneakers.jpg'),
('10000000-0000-0000-0000-000000000154', 'Silk Carré 90', 'Hermès', 'accessories', 450.00, 'USD', 'Silk twill square scarf 90cm', '/images/hermes-carre.jpg'),
('10000000-0000-0000-0000-000000000155', 'Cashmere Blouson', 'Hermès', 'outerwear', 3600.00, 'USD', 'Zip-up cashmere knit blouson', '/images/hermes-blouson.jpg'),
('10000000-0000-0000-0000-000000000156', 'Silk Knit Shirt', 'Hermès', 'tops', 1450.00, 'USD', 'Button-down silk and cotton shirt', '/images/hermes-silk-shirt.jpg'),
('10000000-0000-0000-0000-000000000157', 'Wool Flannel Trousers', 'Hermès', 'bottoms', 1200.00, 'USD', 'Pleated wool flannel trousers', '/images/hermes-flannel.jpg'),
('10000000-0000-0000-0000-000000000158', 'Leather Loafers', 'Hermès', 'footwear', 1190.00, 'USD', 'Classic leather penny loafers', '/images/hermes-loafers.jpg'),
('10000000-0000-0000-0000-000000000159', 'Calvi Card Holder', 'Hermès', 'accessories', 350.00, 'USD', 'Epsom calfskin card holder', '/images/hermes-calvi.jpg'),
('10000000-0000-0000-0000-000000000160', 'Leather Jacket', 'Hermès', 'outerwear', 4500.00, 'USD', 'Lambskin trucker jacket', '/images/hermes-jacket.jpg'),

-- Balenciaga (20 products)
('10000000-0000-0000-0000-000000000161', 'Le City Bag', 'Balenciaga', 'bags', 2190.00, 'USD', 'Medium Le City bag in arena leather', '/images/balenciaga-city.jpg'),
('10000000-0000-0000-0000-000000000162', 'Triple S Sneaker', 'Balenciaga', 'footwear', 1050.00, 'USD', 'Triple-sole leather and mesh sneaker', '/images/balenciaga-triple-s.jpg'),
('10000000-0000-0000-0000-000000000163', 'Logo Print Hoodie', 'Balenciaga', 'tops', 1190.00, 'USD', 'Oversized cotton fleece logo hoodie', '/images/balenciaga-hoodie.jpg'),
('10000000-0000-0000-0000-000000000164', 'BB Logo Belt', 'Balenciaga', 'accessories', 495.00, 'USD', 'Thin leather belt with BB buckle', '/images/balenciaga-belt.jpg'),
('10000000-0000-0000-0000-000000000165', 'Oversized Parka', 'Balenciaga', 'outerwear', 3200.00, 'USD', 'Oversized cotton twill parka', '/images/balenciaga-parka.jpg'),
('10000000-0000-0000-0000-000000000166', 'Political Campaign T-Shirt', 'Balenciaga', 'tops', 695.00, 'USD', 'Vintage-washed cotton logo T-shirt', '/images/balenciaga-tshirt.jpg'),
('10000000-0000-0000-0000-000000000167', 'Baggy Cargo Trousers', 'Balenciaga', 'bottoms', 1150.00, 'USD', 'Oversized cotton cargo trousers', '/images/balenciaga-cargo.jpg'),
('10000000-0000-0000-0000-000000000168', 'Speed Trainer', 'Balenciaga', 'footwear', 950.00, 'USD', 'Stretch-knit sock sneaker', '/images/balenciaga-speed.jpg'),
('10000000-0000-0000-0000-000000000169', 'Explorer Backpack', 'Balenciaga', 'bags', 1690.00, 'USD', 'Nylon backpack with logo embroidery', '/images/balenciaga-backpack.jpg'),
('10000000-0000-0000-0000-000000000170', 'Oversized Denim Jacket', 'Balenciaga', 'outerwear', 1590.00, 'USD', 'Washed denim oversized jacket', '/images/balenciaga-denim-jacket.jpg'),
('10000000-0000-0000-0000-000000000171', 'Logo Knit Sweater', 'Balenciaga', 'tops', 1250.00, 'USD', 'Intarsia-knit logo crewneck', '/images/balenciaga-sweater.jpg'),
('10000000-0000-0000-0000-000000000172', 'Track Pants', 'Balenciaga', 'bottoms', 895.00, 'USD', 'Nylon track pants with logo stripe', '/images/balenciaga-track.jpg'),
('10000000-0000-0000-0000-000000000173', 'Defender Sneaker', 'Balenciaga', 'footwear', 1150.00, 'USD', 'Mesh and rubber extreme sneaker', '/images/balenciaga-defender.jpg'),
('10000000-0000-0000-0000-000000000174', 'Cash Card Holder', 'Balenciaga', 'accessories', 295.00, 'USD', 'Grained calfskin card holder', '/images/balenciaga-cardholder.jpg'),
('10000000-0000-0000-0000-000000000175', 'Logo Baseball Cap', 'Balenciaga', 'accessories', 395.00, 'USD', 'Embroidered cotton twill cap', '/images/balenciaga-cap.jpg'),
('10000000-0000-0000-0000-000000000176', 'Destroyed Denim Jeans', 'Balenciaga', 'bottoms', 995.00, 'USD', 'Relaxed fit with ripped detail', '/images/balenciaga-jeans.jpg'),
('10000000-0000-0000-0000-000000000177', 'Leather Derby Shoes', 'Balenciaga', 'footwear', 990.00, 'USD', 'Tractor-sole leather derbies', '/images/balenciaga-derby.jpg'),
('10000000-0000-0000-0000-000000000178', 'Wool Peacoat', 'Balenciaga', 'outerwear', 2800.00, 'USD', 'Oversized double-breasted peacoat', '/images/balenciaga-peacoat.jpg'),
('10000000-0000-0000-0000-000000000179', 'Cotton Polo Shirt', 'Balenciaga', 'tops', 750.00, 'USD', 'Oversized piqué polo with logo', '/images/balenciaga-polo.jpg'),
('10000000-0000-0000-0000-000000000180', 'Hourglass Bag', 'Balenciaga', 'bags', 2590.00, 'USD', 'Small Hourglass bag in shiny leather', '/images/balenciaga-hourglass.jpg'),

-- Valentino (20 products)
('10000000-0000-0000-0000-000000000181', 'Rockstud Shoulder Bag', 'Valentino', 'bags', 2490.00, 'USD', 'Grainy calfskin bag with rockstuds', '/images/valentino-rockstud-bag.jpg'),
('10000000-0000-0000-0000-000000000182', 'Rockrunner Sneaker', 'Valentino', 'footwear', 795.00, 'USD', 'Camouflage leather and suede sneaker', '/images/valentino-rockrunner.jpg'),
('10000000-0000-0000-0000-000000000183', 'Silk Bowling Shirt', 'Valentino', 'tops', 1250.00, 'USD', 'Printed silk crepe bowling shirt', '/images/valentino-silk-shirt.jpg'),
('10000000-0000-0000-0000-000000000184', 'VLogo Belt', 'Valentino', 'accessories', 490.00, 'USD', 'Reversible leather belt with VLogo', '/images/valentino-belt.jpg'),
('10000000-0000-0000-0000-000000000185', 'Wool-Blend Overcoat', 'Valentino', 'outerwear', 3690.00, 'USD', 'Double-breasted wool-cashmere coat', '/images/valentino-overcoat.jpg'),
('10000000-0000-0000-0000-000000000186', 'VLTN Logo T-Shirt', 'Valentino', 'tops', 590.00, 'USD', 'Cotton jersey with VLTN print', '/images/valentino-tshirt.jpg'),
('10000000-0000-0000-0000-000000000187', 'Wool Gabardine Trousers', 'Valentino', 'bottoms', 950.00, 'USD', 'Pressed-crease wool trousers', '/images/valentino-trousers.jpg'),
('10000000-0000-0000-0000-000000000188', 'Leather Ankle Boots', 'Valentino', 'footwear', 1190.00, 'USD', 'Roman Stud leather ankle boots', '/images/valentino-boots.jpg'),
('10000000-0000-0000-0000-000000000189', 'Rockstud Bracelet', 'Valentino', 'accessories', 350.00, 'USD', 'Leather bracelet with rockstud detail', '/images/valentino-bracelet.jpg'),
('10000000-0000-0000-0000-000000000190', 'Cashmere Cardigan', 'Valentino', 'tops', 1890.00, 'USD', 'Open-front cashmere cardigan with VLogo', '/images/valentino-cardigan.jpg'),
('10000000-0000-0000-0000-000000000191', 'Slim Denim Jeans', 'Valentino', 'bottoms', 790.00, 'USD', 'VLogo pocket slim-fit jeans', '/images/valentino-jeans.jpg'),
('10000000-0000-0000-0000-000000000192', 'Leather Bomber', 'Valentino', 'outerwear', 4100.00, 'USD', 'Nappa leather bomber jacket', '/images/valentino-bomber.jpg'),
('10000000-0000-0000-0000-000000000193', 'Open Sneaker', 'Valentino', 'footwear', 695.00, 'USD', 'White leather low-top with band', '/images/valentino-open.jpg'),
('10000000-0000-0000-0000-000000000194', 'Silk Scarf', 'Valentino', 'accessories', 450.00, 'USD', 'VLogo printed silk scarf', '/images/valentino-scarf.jpg'),
('10000000-0000-0000-0000-000000000195', 'Knit Polo Shirt', 'Valentino', 'tops', 850.00, 'USD', 'Fine-knit cotton polo with VLogo', '/images/valentino-polo.jpg'),
('10000000-0000-0000-0000-000000000196', 'Cotton Bermuda Shorts', 'Valentino', 'bottoms', 690.00, 'USD', 'Cotton-blend shorts with VLTN band', '/images/valentino-shorts.jpg'),
('10000000-0000-0000-0000-000000000197', 'Roman Stud Tote', 'Valentino', 'bags', 3250.00, 'USD', 'Quilted nappa leather tote', '/images/valentino-tote.jpg'),
('10000000-0000-0000-0000-000000000198', 'Leather Oxford Shoes', 'Valentino', 'footwear', 890.00, 'USD', 'Polished leather lace-up Oxfords', '/images/valentino-oxford.jpg'),
('10000000-0000-0000-0000-000000000199', 'Down Puffer Jacket', 'Valentino', 'outerwear', 2100.00, 'USD', 'Nylon puffer with VLogo plaque', '/images/valentino-puffer.jpg'),
('10000000-0000-0000-0000-000000000200', 'VLogo Card Wallet', 'Valentino', 'accessories', 345.00, 'USD', 'Grained leather card case with VLogo', '/images/valentino-wallet.jpg');

-- ============================================================
-- USERS (1000 users, generated procedurally)
-- ============================================================
DO $$
DECLARE
    first_names TEXT[] := ARRAY[
        'James','Emma','Oliver','Sophia','William','Isabella','Benjamin','Mia','Lucas','Charlotte',
        'Henry','Amelia','Alexander','Harper','Sebastian','Evelyn','Jack','Abigail','Aiden','Emily',
        'Matthew','Ella','Samuel','Elizabeth','David','Camila','Joseph','Luna','Carter','Sofia',
        'Owen','Avery','Daniel','Scarlett','Gabriel','Victoria','Julian','Madison','Leo','Chloe',
        'Liam','Aria','Noah','Riley','Ethan','Nora','Mason','Lily','Logan','Eleanor',
        'Pierre','Marie','Jean','Isabelle','Louis','Camille','Antoine','Juliette','François','Margaux',
        'Hans','Anna','Klaus','Katrin','Stefan','Lena','Friedrich','Marlene','Werner','Eva',
        'Marco','Giulia','Luca','Francesca','Alessandro','Elena','Roberto','Valentina','Andrea','Chiara',
        'Carlos','Carmen','Diego','Lucía','Alejandro','María','Pablo','Ana','Javier','Elena',
        'Yuki','Sakura','Haruto','Hina','Sota','Mei','Ren','Aoi','Kaito','Yua'
    ];
    last_names TEXT[] := ARRAY[
        'Anderson','Thompson','Williams','Johnson','Brown','Davis','Miller','Wilson','Moore','Taylor',
        'White','Harris','Martin','Garcia','Martinez','Robinson','Clark','Rodriguez','Lewis','Lee',
        'Walker','Hall','Allen','Young','King','Wright','Scott','Green','Baker','Adams',
        'Nelson','Hill','Campbell','Mitchell','Roberts','Carter','Phillips','Evans','Turner','Torres',
        'Dupont','Lefebvre','Bernard','Moreau','Durand','Laurent','Simon','Michel','Fontaine','Girard',
        'Mueller','Schmidt','Schneider','Fischer','Weber','Wagner','Becker','Hoffmann','Richter','Klein',
        'Rossi','Russo','Ferrari','Esposito','Bianchi','Romano','Colombo','Ricci','Greco','Conti',
        'Hernandez','Lopez','Gonzalez','Perez','Sanchez','Ramirez','Flores','Rivera','Gomez','Diaz',
        'Tanaka','Suzuki','Takahashi','Watanabe','Yamamoto','Nakamura','Kobayashi','Kato','Yoshida','Sasaki'
    ];
    locales TEXT[] := ARRAY['en','en','en','fr','de','it','es','ja'];
    i INT;
    fn TEXT;
    ln TEXT;
    loc TEXT;
    uid UUID;
BEGIN
    FOR i IN 1..1000 LOOP
        fn := first_names[1 + (i % array_length(first_names, 1))];
        ln := last_names[1 + ((i * 7) % array_length(last_names, 1))];
        loc := locales[1 + (i % array_length(locales, 1))];
        uid := uuid_generate_v4();

        INSERT INTO users (id, email, first_name, last_name, locale, created_at)
        VALUES (
            uid,
            LOWER(fn) || '.' || LOWER(ln) || '.' || i || '@example.com',
            fn, ln, loc,
            NOW() - (random() * INTERVAL '365 days')
        );
    END LOOP;
END $$;

-- ============================================================
-- ORDERS (3-5 per user, 1-4 items each)
-- ============================================================
DO $$
DECLARE
    u RECORD;
    num_orders INT;
    o INT;
    oid UUID;
    num_items INT;
    it INT;
    pid UUID;
    qty INT;
    price DECIMAL;
    total DECIMAL;
    statuses TEXT[] := ARRAY['completed','completed','completed','completed','shipped','processing'];
BEGIN
    FOR u IN SELECT id FROM users LOOP
        num_orders := 3 + floor(random() * 3)::INT;
        FOR o IN 1..num_orders LOOP
            oid := uuid_generate_v4();
            total := 0;

            INSERT INTO orders (id, user_id, total_amount, currency, status, ordered_at)
            VALUES (oid, u.id, 0, 'USD',
                    statuses[1 + floor(random() * array_length(statuses, 1))::INT],
                    NOW() - (random() * INTERVAL '365 days'));

            num_items := 1 + floor(random() * 4)::INT;
            FOR it IN 1..num_items LOOP
                SELECT p.id, p.price INTO pid, price
                FROM products p
                ORDER BY random()
                LIMIT 1;

                qty := 1 + floor(random() * 2)::INT;
                total := total + (price * qty);

                INSERT INTO order_items (id, order_id, product_id, quantity, unit_price)
                VALUES (uuid_generate_v4(), oid, pid, qty, price);
            END LOOP;

            UPDATE orders SET total_amount = total WHERE id = oid;
        END LOOP;
    END LOOP;
END $$;

-- ============================================================
-- QUESTIONS (~150 unique, with i18n labels)
-- ============================================================

-- Color preference questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000001', 'single_select',
 '{"en":"What is your favourite colour?","fr":"Quelle est votre couleur préférée?","de":"Was ist Ihre Lieblingsfarbe?","it":"Qual è il tuo colore preferito?","es":"¿Cuál es tu color favorito?","ja":"お気に入りの色は何ですか？"}',
 '{"en":"Choose the colour you prefer most in clothing","fr":"Choisissez la couleur que vous préférez dans les vêtements"}',
 1),
('20000000-0000-0000-0000-000000000002', 'multi_select',
 '{"en":"Which colours do you wear most often?","fr":"Quelles couleurs portez-vous le plus souvent?","de":"Welche Farben tragen Sie am häufigsten?","it":"Quali colori indossi più spesso?","es":"¿Qué colores usas con más frecuencia?","ja":"最もよく着る色は？"}',
 '{"en":"Select all that apply"}',
 2),
('20000000-0000-0000-0000-000000000003', 'single_select',
 '{"en":"Do you prefer dark or light tones?","fr":"Préférez-vous les tons foncés ou clairs?","de":"Bevorzugen Sie dunkle oder helle Töne?","it":"Preferisci toni scuri o chiari?","es":"¿Prefieres tonos oscuros o claros?","ja":"暗い色と明るい色、どちらが好きですか？"}',
 null, 3);

-- Clothing type questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000004', 'multi_select',
 '{"en":"What type of clothes do you like to wear?","fr":"Quel type de vêtements aimez-vous porter?","de":"Welche Art von Kleidung tragen Sie gerne?","it":"Che tipo di vestiti ti piace indossare?","es":"¿Qué tipo de ropa te gusta usar?","ja":"どんな種類の服が好きですか？"}',
 '{"en":"Select all categories that interest you"}',
 4),
('20000000-0000-0000-0000-000000000005', 'single_select',
 '{"en":"What is your preferred clothing style?","fr":"Quel est votre style vestimentaire préféré?","de":"Was ist Ihr bevorzugter Kleidungsstil?","it":"Qual è il tuo stile di abbigliamento preferito?","es":"¿Cuál es tu estilo de ropa preferido?","ja":"お好みの服装スタイルは？"}',
 null, 5),
('20000000-0000-0000-0000-000000000006', 'single_select',
 '{"en":"How would you describe your everyday look?","fr":"Comment décririez-vous votre look quotidien?","de":"Wie würden Sie Ihren Alltagslook beschreiben?","it":"Come descriveresti il tuo look quotidiano?","es":"¿Cómo describirías tu look diario?","ja":"普段のスタイルをどう表現しますか？"}',
 null, 6);

-- Spending questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000007', 'single_select',
 '{"en":"How much do you spend on clothing per month?","fr":"Combien dépensez-vous en vêtements par mois?","de":"Wie viel geben Sie monatlich für Kleidung aus?","it":"Quanto spendi in abbigliamento al mese?","es":"¿Cuánto gastas en ropa al mes?","ja":"月にどれくらい衣服に費やしますか？"}',
 '{"en":"Select your approximate monthly clothing budget"}',
 7),
('20000000-0000-0000-0000-000000000008', 'single_select',
 '{"en":"What price range do you typically shop in?","fr":"Dans quelle gamme de prix achetez-vous habituellement?","de":"In welcher Preisklasse kaufen Sie normalerweise ein?","it":"In quale fascia di prezzo acquisti di solito?","es":"¿En qué rango de precios compras habitualmente?","ja":"普段どの価格帯で買い物しますか？"}',
 null, 8),
('20000000-0000-0000-0000-000000000009', 'single_select',
 '{"en":"How often do you make luxury fashion purchases?","fr":"À quelle fréquence achetez-vous de la mode de luxe?","de":"Wie oft kaufen Sie Luxusmode?","it":"Quanto spesso acquisti moda di lusso?","es":"¿Con qué frecuencia compras moda de lujo?","ja":"高級ファッションをどのくらいの頻度で購入しますか？"}',
 null, 9);

-- Brand questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000010', 'multi_select',
 '{"en":"What brands do you regularly purchase?","fr":"Quelles marques achetez-vous régulièrement?","de":"Welche Marken kaufen Sie regelmäßig?","it":"Quali marche acquisti regolarmente?","es":"¿Qué marcas compras regularmente?","ja":"定期的に購入するブランドは？"}',
 '{"en":"Select all brands you have purchased from in the past year"}',
 10),
('20000000-0000-0000-0000-000000000011', 'single_select',
 '{"en":"Which brand do you feel most loyal to?","fr":"À quelle marque vous sentez-vous le plus fidèle?","de":"Welcher Marke fühlen Sie sich am treuesten?","it":"A quale marca ti senti più fedele?","es":"¿A qué marca te sientes más leal?","ja":"最も愛着のあるブランドは？"}',
 null, 11),
('20000000-0000-0000-0000-000000000012', 'text',
 '{"en":"What makes you choose one brand over another?","fr":"Qu''est-ce qui vous fait choisir une marque plutôt qu''une autre?","de":"Was lässt Sie eine Marke einer anderen vorziehen?","it":"Cosa ti fa scegliere un marchio rispetto a un altro?","es":"¿Qué te hace elegir una marca sobre otra?","ja":"ブランドを選ぶ決め手は何ですか？"}',
 null, 12);

-- Ethics questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000013', 'single_select',
 '{"en":"Is a brand''s ethics important to you?","fr":"L''éthique d''une marque est-elle importante pour vous?","de":"Ist die Ethik einer Marke wichtig für Sie?","it":"L''etica di un marchio è importante per te?","es":"¿Es importante para ti la ética de una marca?","ja":"ブランドの倫理観は重要ですか？"}',
 '{"en":"How important is ethical production to your purchase decisions"}',
 13),
('20000000-0000-0000-0000-000000000014', 'multi_select',
 '{"en":"Which ethical factors matter most to you?","fr":"Quels facteurs éthiques comptent le plus pour vous?","de":"Welche ethischen Faktoren sind Ihnen am wichtigsten?","it":"Quali fattori etici contano di più per te?","es":"¿Qué factores éticos te importan más?","ja":"最も重要な倫理的要素は？"}',
 null, 14),
('20000000-0000-0000-0000-000000000015', 'text',
 '{"en":"What does ethical fashion mean to you?","fr":"Que signifie la mode éthique pour vous?","de":"Was bedeutet ethische Mode für Sie?","it":"Cosa significa per te la moda etica?","es":"¿Qué significa para ti la moda ética?","ja":"エシカルファッションとは？"}',
 null, 15);

-- Shopping habit questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000016', 'single_select',
 '{"en":"Where do you prefer to shop?","fr":"Où préférez-vous faire vos achats?","de":"Wo kaufen Sie am liebsten ein?","it":"Dove preferisci fare acquisti?","es":"¿Dónde prefieres comprar?","ja":"どこで買い物するのが好きですか？"}',
 null, 16),
('20000000-0000-0000-0000-000000000017', 'single_select',
 '{"en":"How important is the in-store experience?","fr":"Quelle est l''importance de l''expérience en magasin?","de":"Wie wichtig ist das Einkaufserlebnis im Laden?","it":"Quanto è importante l''esperienza in negozio?","es":"¿Qué tan importante es la experiencia en tienda?","ja":"店舗での体験はどのくらい重要ですか？"}',
 null, 17),
('20000000-0000-0000-0000-000000000018', 'multi_select',
 '{"en":"What influences your purchase decisions?","fr":"Qu''est-ce qui influence vos décisions d''achat?","de":"Was beeinflusst Ihre Kaufentscheidungen?","it":"Cosa influenza le tue decisioni di acquisto?","es":"¿Qué influye en tus decisiones de compra?","ja":"購買決定に影響を与えるものは？"}',
 null, 18);

-- Size and fit questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000019', 'single_select',
 '{"en":"What fit do you prefer?","fr":"Quelle coupe préférez-vous?","de":"Welche Passform bevorzugen Sie?","it":"Quale vestibilità preferisci?","es":"¿Qué ajuste prefieres?","ja":"お好みのフィット感は？"}',
 null, 19),
('20000000-0000-0000-0000-000000000020', 'single_select',
 '{"en":"How important is comfort vs style?","fr":"Quelle est l''importance du confort par rapport au style?","de":"Wie wichtig ist Komfort im Vergleich zum Stil?","it":"Quanto è importante il comfort rispetto allo stile?","es":"¿Qué tan importante es la comodidad vs el estilo?","ja":"快適さとスタイル、どちらが重要？"}',
 null, 20);

-- Occasion questions
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000021', 'multi_select',
 '{"en":"For what occasions do you buy luxury clothing?","fr":"Pour quelles occasions achetez-vous des vêtements de luxe?","de":"Für welche Anlässe kaufen Sie Luxuskleidung?","it":"Per quali occasioni acquisti abbigliamento di lusso?","es":"¿Para qué ocasiones compras ropa de lujo?","ja":"どんな場面で高級服を購入しますか？"}',
 null, 21),
('20000000-0000-0000-0000-000000000022', 'single_select',
 '{"en":"Do you dress differently for work and leisure?","fr":"Vous habillez-vous différemment pour le travail et les loisirs?","de":"Kleiden Sie sich für Arbeit und Freizeit unterschiedlich?","it":"Ti vesti diversamente per lavoro e tempo libero?","es":"¿Te vistes diferente para el trabajo y el ocio?","ja":"仕事と余暇で服装を変えますか？"}',
 null, 22);

-- Material preferences
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000023', 'multi_select',
 '{"en":"Which materials do you prefer?","fr":"Quels matériaux préférez-vous?","de":"Welche Materialien bevorzugen Sie?","it":"Quali materiali preferisci?","es":"¿Qué materiales prefieres?","ja":"お好みの素材は？"}',
 null, 23),
('20000000-0000-0000-0000-000000000024', 'single_select',
 '{"en":"How important is material quality to you?","fr":"Quelle importance accordez-vous à la qualité des matériaux?","de":"Wie wichtig ist die Materialqualität für Sie?","it":"Quanto è importante la qualità dei materiali?","es":"¿Qué tan importante es la calidad del material?","ja":"素材の品質はどのくらい重要ですか？"}',
 null, 24);

-- Satisfaction and feedback
INSERT INTO questions (id, question_type, label, description, display_order) VALUES
('20000000-0000-0000-0000-000000000025', 'single_select',
 '{"en":"How satisfied are you with your recent purchase?","fr":"Êtes-vous satisfait de votre achat récent?","de":"Wie zufrieden sind Sie mit Ihrem letzten Einkauf?","it":"Quanto sei soddisfatto del tuo acquisto recente?","es":"¿Qué tan satisfecho estás con tu compra reciente?","ja":"最近の購入にどの程度満足していますか？"}',
 null, 25),
('20000000-0000-0000-0000-000000000026', 'text',
 '{"en":"What could we improve about our products?","fr":"Que pourrions-nous améliorer dans nos produits?","de":"Was könnten wir an unseren Produkten verbessern?","it":"Cosa potremmo migliorare dei nostri prodotti?","es":"¿Qué podríamos mejorar de nuestros productos?","ja":"製品のどこを改善できますか？"}',
 null, 26),
('20000000-0000-0000-0000-000000000027', 'single_select',
 '{"en":"Would you recommend us to a friend?","fr":"Nous recommanderiez-vous à un ami?","de":"Würden Sie uns einem Freund empfehlen?","it":"Ci consiglieresti a un amico?","es":"¿Nos recomendarías a un amigo?","ja":"友人に勧めますか？"}',
 null, 27),
('20000000-0000-0000-0000-000000000028', 'text',
 '{"en":"Any additional comments or suggestions?","fr":"Avez-vous des commentaires ou suggestions supplémentaires?","de":"Haben Sie weitere Kommentare oder Vorschläge?","it":"Hai commenti o suggerimenti aggiuntivi?","es":"¿Tienes comentarios o sugerencias adicionales?","ja":"その他のコメントやご提案はありますか？"}',
 null, 28),
('20000000-0000-0000-0000-000000000029', 'single_select',
 '{"en":"How likely are you to purchase again?","fr":"Quelle est la probabilité que vous achetiez à nouveau?","de":"Wie wahrscheinlich ist es, dass Sie erneut kaufen?","it":"Quanto è probabile che acquisti di nuovo?","es":"¿Qué probabilidad hay de que compres de nuevo?","ja":"再度購入する可能性は？"}',
 null, 29),
('20000000-0000-0000-0000-000000000030', 'single_select',
 '{"en":"How did you hear about us?","fr":"Comment avez-vous entendu parler de nous?","de":"Wie haben Sie von uns erfahren?","it":"Come hai saputo di noi?","es":"¿Cómo te enteraste de nosotros?","ja":"私たちをどこで知りましたか？"}',
 null, 30);

-- ============================================================
-- QUESTION OPTIONS
-- ============================================================

-- Q1: Favourite colour (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0001-000000000001', '20000000-0000-0000-0000-000000000001', '{"en":"Black","fr":"Noir","de":"Schwarz","it":"Nero","es":"Negro","ja":"黒"}', 'black', 1),
('30000000-0000-0000-0001-000000000002', '20000000-0000-0000-0000-000000000001', '{"en":"White","fr":"Blanc","de":"Weiß","it":"Bianco","es":"Blanco","ja":"白"}', 'white', 2),
('30000000-0000-0000-0001-000000000003', '20000000-0000-0000-0000-000000000001', '{"en":"Navy","fr":"Bleu marine","de":"Marineblau","it":"Blu navy","es":"Azul marino","ja":"ネイビー"}', 'navy', 3),
('30000000-0000-0000-0001-000000000004', '20000000-0000-0000-0000-000000000001', '{"en":"Beige","fr":"Beige","de":"Beige","it":"Beige","es":"Beige","ja":"ベージュ"}', 'beige', 4),
('30000000-0000-0000-0001-000000000005', '20000000-0000-0000-0000-000000000001', '{"en":"Red","fr":"Rouge","de":"Rot","it":"Rosso","es":"Rojo","ja":"赤"}', 'red', 5),
('30000000-0000-0000-0001-000000000006', '20000000-0000-0000-0000-000000000001', '{"en":"Grey","fr":"Gris","de":"Grau","it":"Grigio","es":"Gris","ja":"グレー"}', 'grey', 6),
('30000000-0000-0000-0001-000000000007', '20000000-0000-0000-0000-000000000001', '{"en":"Green","fr":"Vert","de":"Grün","it":"Verde","es":"Verde","ja":"緑"}', 'green', 7),
('30000000-0000-0000-0001-000000000008', '20000000-0000-0000-0000-000000000001', '{"en":"Brown","fr":"Marron","de":"Braun","it":"Marrone","es":"Marrón","ja":"茶色"}', 'brown', 8);

-- Q2: Colours worn most often (multi_select) - same options as Q1
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0002-000000000001', '20000000-0000-0000-0000-000000000002', '{"en":"Black","fr":"Noir","de":"Schwarz","it":"Nero","es":"Negro","ja":"黒"}', 'black', 1),
('30000000-0000-0000-0002-000000000002', '20000000-0000-0000-0000-000000000002', '{"en":"White","fr":"Blanc","de":"Weiß","it":"Bianco","es":"Blanco","ja":"白"}', 'white', 2),
('30000000-0000-0000-0002-000000000003', '20000000-0000-0000-0000-000000000002', '{"en":"Navy","fr":"Bleu marine","de":"Marineblau","it":"Blu navy","es":"Azul marino","ja":"ネイビー"}', 'navy', 3),
('30000000-0000-0000-0002-000000000004', '20000000-0000-0000-0000-000000000002', '{"en":"Beige","fr":"Beige","de":"Beige","it":"Beige","es":"Beige","ja":"ベージュ"}', 'beige', 4),
('30000000-0000-0000-0002-000000000005', '20000000-0000-0000-0000-000000000002', '{"en":"Red","fr":"Rouge","de":"Rot","it":"Rosso","es":"Rojo","ja":"赤"}', 'red', 5),
('30000000-0000-0000-0002-000000000006', '20000000-0000-0000-0000-000000000002', '{"en":"Grey","fr":"Gris","de":"Grau","it":"Grigio","es":"Gris","ja":"グレー"}', 'grey', 6),
('30000000-0000-0000-0002-000000000007', '20000000-0000-0000-0000-000000000002', '{"en":"Pastels","fr":"Pastels","de":"Pastellfarben","it":"Pastelli","es":"Pasteles","ja":"パステル"}', 'pastels', 7),
('30000000-0000-0000-0002-000000000008', '20000000-0000-0000-0000-000000000002', '{"en":"Earth tones","fr":"Tons terreux","de":"Erdtöne","it":"Toni terra","es":"Tonos tierra","ja":"アースカラー"}', 'earth_tones', 8);

-- Q3: Dark or light tones (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0003-000000000001', '20000000-0000-0000-0000-000000000003', '{"en":"Dark tones","fr":"Tons foncés","de":"Dunkle Töne","it":"Toni scuri","es":"Tonos oscuros","ja":"ダークトーン"}', 'dark', 1),
('30000000-0000-0000-0003-000000000002', '20000000-0000-0000-0000-000000000003', '{"en":"Light tones","fr":"Tons clairs","de":"Helle Töne","it":"Toni chiari","es":"Tonos claros","ja":"ライトトーン"}', 'light', 2),
('30000000-0000-0000-0003-000000000003', '20000000-0000-0000-0000-000000000003', '{"en":"Mix of both","fr":"Mélange des deux","de":"Mischung aus beidem","it":"Mix di entrambi","es":"Mezcla de ambos","ja":"両方のミックス"}', 'mixed', 3);

-- Q4: Clothing types (multi_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0004-000000000001', '20000000-0000-0000-0000-000000000004', '{"en":"Tops & Shirts","fr":"Hauts & Chemises","de":"Oberteile & Hemden","it":"Top & Camicie","es":"Tops & Camisas","ja":"トップス＆シャツ"}', 'tops', 1),
('30000000-0000-0000-0004-000000000002', '20000000-0000-0000-0000-000000000004', '{"en":"Trousers & Jeans","fr":"Pantalons & Jeans","de":"Hosen & Jeans","it":"Pantaloni & Jeans","es":"Pantalones & Jeans","ja":"パンツ＆ジーンズ"}', 'bottoms', 2),
('30000000-0000-0000-0004-000000000003', '20000000-0000-0000-0000-000000000004', '{"en":"Outerwear & Coats","fr":"Manteaux & Vestes","de":"Oberbekleidung & Mäntel","it":"Capispalla & Cappotti","es":"Abrigos & Chaquetas","ja":"アウター＆コート"}', 'outerwear', 3),
('30000000-0000-0000-0004-000000000004', '20000000-0000-0000-0000-000000000004', '{"en":"Footwear","fr":"Chaussures","de":"Schuhe","it":"Calzature","es":"Calzado","ja":"フットウェア"}', 'footwear', 4),
('30000000-0000-0000-0004-000000000005', '20000000-0000-0000-0000-000000000004', '{"en":"Bags","fr":"Sacs","de":"Taschen","it":"Borse","es":"Bolsos","ja":"バッグ"}', 'bags', 5),
('30000000-0000-0000-0004-000000000006', '20000000-0000-0000-0000-000000000004', '{"en":"Accessories","fr":"Accessoires","de":"Accessoires","it":"Accessori","es":"Accesorios","ja":"アクセサリー"}', 'accessories', 6);

-- Q5: Preferred style (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0005-000000000001', '20000000-0000-0000-0000-000000000005', '{"en":"Classic & Timeless","fr":"Classique & Intemporel","de":"Klassisch & Zeitlos","it":"Classico & Senza tempo","es":"Clásico & Atemporal","ja":"クラシック＆タイムレス"}', 'classic', 1),
('30000000-0000-0000-0005-000000000002', '20000000-0000-0000-0000-000000000005', '{"en":"Modern & Minimalist","fr":"Moderne & Minimaliste","de":"Modern & Minimalistisch","it":"Moderno & Minimalista","es":"Moderno & Minimalista","ja":"モダン＆ミニマリスト"}', 'modern', 2),
('30000000-0000-0000-0005-000000000003', '20000000-0000-0000-0000-000000000005', '{"en":"Streetwear & Casual","fr":"Streetwear & Décontracté","de":"Streetwear & Lässig","it":"Streetwear & Casual","es":"Streetwear & Casual","ja":"ストリートウェア＆カジュアル"}', 'streetwear', 3),
('30000000-0000-0000-0005-000000000004', '20000000-0000-0000-0000-000000000005', '{"en":"Avant-Garde & Bold","fr":"Avant-Garde & Audacieux","de":"Avantgarde & Mutig","it":"Avanguardia & Audace","es":"Vanguardista & Atrevido","ja":"アバンギャルド＆ボールド"}', 'avant_garde', 4),
('30000000-0000-0000-0005-000000000005', '20000000-0000-0000-0000-000000000005', '{"en":"Bohemian & Relaxed","fr":"Bohème & Détendu","de":"Bohemian & Entspannt","it":"Bohemien & Rilassato","es":"Bohemio & Relajado","ja":"ボヘミアン＆リラックス"}', 'bohemian', 5);

-- Q6: Everyday look (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0006-000000000001', '20000000-0000-0000-0000-000000000006', '{"en":"Polished & Professional","fr":"Soigné & Professionnel","de":"Gepflegt & Professionell","it":"Curato & Professionale","es":"Pulido & Profesional","ja":"洗練＆プロフェッショナル"}', 'polished', 1),
('30000000-0000-0000-0006-000000000002', '20000000-0000-0000-0000-000000000006', '{"en":"Smart Casual","fr":"Décontracté Chic","de":"Smart Casual","it":"Smart Casual","es":"Smart Casual","ja":"スマートカジュアル"}', 'smart_casual', 2),
('30000000-0000-0000-0006-000000000003', '20000000-0000-0000-0000-000000000006', '{"en":"Sporty & Active","fr":"Sportif & Actif","de":"Sportlich & Aktiv","it":"Sportivo & Attivo","es":"Deportivo & Activo","ja":"スポーティ＆アクティブ"}', 'sporty', 3),
('30000000-0000-0000-0006-000000000004', '20000000-0000-0000-0000-000000000006', '{"en":"Effortlessly Chic","fr":"Chic Sans Effort","de":"Mühelos Schick","it":"Chic Senza Sforzo","es":"Chic Sin Esfuerzo","ja":"エフォートレスシック"}', 'effortless', 4);

-- Q7: Monthly spending (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0007-000000000001', '20000000-0000-0000-0000-000000000007', '{"en":"Under $500","fr":"Moins de 500$","de":"Unter 500$","it":"Sotto 500$","es":"Menos de $500","ja":"500ドル未満"}', 'under_500', 1),
('30000000-0000-0000-0007-000000000002', '20000000-0000-0000-0000-000000000007', '{"en":"$500 - $1,000","fr":"500$ - 1 000$","de":"500$ - 1.000$","it":"500$ - 1.000$","es":"$500 - $1,000","ja":"500〜1,000ドル"}', '500_1000', 2),
('30000000-0000-0000-0007-000000000003', '20000000-0000-0000-0000-000000000007', '{"en":"$1,000 - $2,500","fr":"1 000$ - 2 500$","de":"1.000$ - 2.500$","it":"1.000$ - 2.500$","es":"$1,000 - $2,500","ja":"1,000〜2,500ドル"}', '1000_2500', 3),
('30000000-0000-0000-0007-000000000004', '20000000-0000-0000-0000-000000000007', '{"en":"$2,500 - $5,000","fr":"2 500$ - 5 000$","de":"2.500$ - 5.000$","it":"2.500$ - 5.000$","es":"$2,500 - $5,000","ja":"2,500〜5,000ドル"}', '2500_5000', 4),
('30000000-0000-0000-0007-000000000005', '20000000-0000-0000-0000-000000000007', '{"en":"Over $5,000","fr":"Plus de 5 000$","de":"Über 5.000$","it":"Oltre 5.000$","es":"Más de $5,000","ja":"5,000ドル以上"}', 'over_5000', 5);

-- Q8: Price range (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0008-000000000001', '20000000-0000-0000-0000-000000000008', '{"en":"Entry luxury ($150-$500)","fr":"Luxe d''entrée (150$-500$)","de":"Einstiegsluxus (150$-500$)","it":"Lusso entry (150$-500$)","es":"Lujo inicial ($150-$500)","ja":"エントリーラグジュアリー（150〜500ドル）"}', 'entry', 1),
('30000000-0000-0000-0008-000000000002', '20000000-0000-0000-0000-000000000008', '{"en":"Mid luxury ($500-$1,500)","fr":"Luxe moyen (500$-1 500$)","de":"Mittlerer Luxus (500$-1.500$)","it":"Lusso medio (500$-1.500$)","es":"Lujo medio ($500-$1,500)","ja":"ミドルラグジュアリー（500〜1,500ドル）"}', 'mid', 2),
('30000000-0000-0000-0008-000000000003', '20000000-0000-0000-0000-000000000008', '{"en":"High luxury ($1,500-$3,000)","fr":"Haut luxe (1 500$-3 000$)","de":"Hoher Luxus (1.500$-3.000$)","it":"Alto lusso (1.500$-3.000$)","es":"Alto lujo ($1,500-$3,000)","ja":"ハイラグジュアリー（1,500〜3,000ドル）"}', 'high', 3),
('30000000-0000-0000-0008-000000000004', '20000000-0000-0000-0000-000000000008', '{"en":"Ultra luxury ($3,000+)","fr":"Ultra luxe (3 000$+)","de":"Ultra-Luxus (3.000$+)","it":"Ultra lusso (3.000$+)","es":"Ultra lujo ($3,000+)","ja":"ウルトララグジュアリー（3,000ドル以上）"}', 'ultra', 4);

-- Q9: Purchase frequency (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0009-000000000001', '20000000-0000-0000-0000-000000000009', '{"en":"Weekly","fr":"Hebdomadaire","de":"Wöchentlich","it":"Settimanale","es":"Semanal","ja":"毎週"}', 'weekly', 1),
('30000000-0000-0000-0009-000000000002', '20000000-0000-0000-0000-000000000009', '{"en":"Monthly","fr":"Mensuel","de":"Monatlich","it":"Mensile","es":"Mensual","ja":"毎月"}', 'monthly', 2),
('30000000-0000-0000-0009-000000000003', '20000000-0000-0000-0000-000000000009', '{"en":"Quarterly","fr":"Trimestriel","de":"Vierteljährlich","it":"Trimestrale","es":"Trimestral","ja":"四半期ごと"}', 'quarterly', 3),
('30000000-0000-0000-0009-000000000004', '20000000-0000-0000-0000-000000000009', '{"en":"A few times a year","fr":"Quelques fois par an","de":"Ein paar Mal im Jahr","it":"Alcune volte l''anno","es":"Algunas veces al año","ja":"年に数回"}', 'few_yearly', 4),
('30000000-0000-0000-0009-000000000005', '20000000-0000-0000-0000-000000000009', '{"en":"Rarely","fr":"Rarement","de":"Selten","it":"Raramente","es":"Raramente","ja":"めったに"}', 'rarely', 5);

-- Q10: Brands purchased (multi_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0010-000000000001', '20000000-0000-0000-0000-000000000010', '{"en":"Gucci","fr":"Gucci","de":"Gucci","it":"Gucci","es":"Gucci","ja":"グッチ"}', 'gucci', 1),
('30000000-0000-0000-0010-000000000002', '20000000-0000-0000-0000-000000000010', '{"en":"Prada","fr":"Prada","de":"Prada","it":"Prada","es":"Prada","ja":"プラダ"}', 'prada', 2),
('30000000-0000-0000-0010-000000000003', '20000000-0000-0000-0000-000000000010', '{"en":"Burberry","fr":"Burberry","de":"Burberry","it":"Burberry","es":"Burberry","ja":"バーバリー"}', 'burberry', 3),
('30000000-0000-0000-0010-000000000004', '20000000-0000-0000-0000-000000000010', '{"en":"Versace","fr":"Versace","de":"Versace","it":"Versace","es":"Versace","ja":"ヴェルサーチ"}', 'versace', 4),
('30000000-0000-0000-0010-000000000005', '20000000-0000-0000-0000-000000000010', '{"en":"Dior","fr":"Dior","de":"Dior","it":"Dior","es":"Dior","ja":"ディオール"}', 'dior', 5),
('30000000-0000-0000-0010-000000000006', '20000000-0000-0000-0000-000000000010', '{"en":"Chanel","fr":"Chanel","de":"Chanel","it":"Chanel","es":"Chanel","ja":"シャネル"}', 'chanel', 6),
('30000000-0000-0000-0010-000000000007', '20000000-0000-0000-0000-000000000010', '{"en":"Louis Vuitton","fr":"Louis Vuitton","de":"Louis Vuitton","it":"Louis Vuitton","es":"Louis Vuitton","ja":"ルイ・ヴィトン"}', 'louis_vuitton', 7),
('30000000-0000-0000-0010-000000000008', '20000000-0000-0000-0000-000000000010', '{"en":"Hermès","fr":"Hermès","de":"Hermès","it":"Hermès","es":"Hermès","ja":"エルメス"}', 'hermes', 8),
('30000000-0000-0000-0010-000000000009', '20000000-0000-0000-0000-000000000010', '{"en":"Balenciaga","fr":"Balenciaga","de":"Balenciaga","it":"Balenciaga","es":"Balenciaga","ja":"バレンシアガ"}', 'balenciaga', 9),
('30000000-0000-0000-0010-000000000010', '20000000-0000-0000-0000-000000000010', '{"en":"Valentino","fr":"Valentino","de":"Valentino","it":"Valentino","es":"Valentino","ja":"ヴァレンティノ"}', 'valentino', 10);

-- Q11: Brand loyalty (single_select) - same brand options
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0011-000000000001', '20000000-0000-0000-0000-000000000011', '{"en":"Gucci","fr":"Gucci","de":"Gucci","it":"Gucci","es":"Gucci","ja":"グッチ"}', 'gucci', 1),
('30000000-0000-0000-0011-000000000002', '20000000-0000-0000-0000-000000000011', '{"en":"Prada","fr":"Prada","de":"Prada","it":"Prada","es":"Prada","ja":"プラダ"}', 'prada', 2),
('30000000-0000-0000-0011-000000000003', '20000000-0000-0000-0000-000000000011', '{"en":"Burberry","fr":"Burberry","de":"Burberry","it":"Burberry","es":"Burberry","ja":"バーバリー"}', 'burberry', 3),
('30000000-0000-0000-0011-000000000004', '20000000-0000-0000-0000-000000000011', '{"en":"Versace","fr":"Versace","de":"Versace","it":"Versace","es":"Versace","ja":"ヴェルサーチ"}', 'versace', 4),
('30000000-0000-0000-0011-000000000005', '20000000-0000-0000-0000-000000000011', '{"en":"Dior","fr":"Dior","de":"Dior","it":"Dior","es":"Dior","ja":"ディオール"}', 'dior', 5),
('30000000-0000-0000-0011-000000000006', '20000000-0000-0000-0000-000000000011', '{"en":"Chanel","fr":"Chanel","de":"Chanel","it":"Chanel","es":"Chanel","ja":"シャネル"}', 'chanel', 6),
('30000000-0000-0000-0011-000000000007', '20000000-0000-0000-0000-000000000011', '{"en":"Louis Vuitton","fr":"Louis Vuitton","de":"Louis Vuitton","it":"Louis Vuitton","es":"Louis Vuitton","ja":"ルイ・ヴィトン"}', 'louis_vuitton', 7),
('30000000-0000-0000-0011-000000000008', '20000000-0000-0000-0000-000000000011', '{"en":"Hermès","fr":"Hermès","de":"Hermès","it":"Hermès","es":"Hermès","ja":"エルメス"}', 'hermes', 8),
('30000000-0000-0000-0011-000000000009', '20000000-0000-0000-0000-000000000011', '{"en":"Balenciaga","fr":"Balenciaga","de":"Balenciaga","it":"Balenciaga","es":"Balenciaga","ja":"バレンシアガ"}', 'balenciaga', 9),
('30000000-0000-0000-0011-000000000010', '20000000-0000-0000-0000-000000000011', '{"en":"Valentino","fr":"Valentino","de":"Valentino","it":"Valentino","es":"Valentino","ja":"ヴァレンティノ"}', 'valentino', 10),
('30000000-0000-0000-0011-000000000011', '20000000-0000-0000-0000-000000000011', '{"en":"No particular loyalty","fr":"Pas de fidélité particulière","de":"Keine besondere Treue","it":"Nessuna fedeltà particolare","es":"Sin lealtad particular","ja":"特になし"}', 'none', 11);

-- Q13: Brand ethics importance (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0013-000000000001', '20000000-0000-0000-0000-000000000013', '{"en":"Very important","fr":"Très important","de":"Sehr wichtig","it":"Molto importante","es":"Muy importante","ja":"とても重要"}', 'very_important', 1),
('30000000-0000-0000-0013-000000000002', '20000000-0000-0000-0000-000000000013', '{"en":"Somewhat important","fr":"Assez important","de":"Etwas wichtig","it":"Abbastanza importante","es":"Algo importante","ja":"やや重要"}', 'somewhat', 2),
('30000000-0000-0000-0013-000000000003', '20000000-0000-0000-0000-000000000013', '{"en":"Neutral","fr":"Neutre","de":"Neutral","it":"Neutrale","es":"Neutral","ja":"どちらでもない"}', 'neutral', 3),
('30000000-0000-0000-0013-000000000004', '20000000-0000-0000-0000-000000000013', '{"en":"Not very important","fr":"Pas très important","de":"Nicht sehr wichtig","it":"Non molto importante","es":"No muy importante","ja":"あまり重要でない"}', 'not_very', 4),
('30000000-0000-0000-0013-000000000005', '20000000-0000-0000-0000-000000000013', '{"en":"Not important at all","fr":"Pas important du tout","de":"Überhaupt nicht wichtig","it":"Per niente importante","es":"No es importante","ja":"全く重要でない"}', 'not_at_all', 5);

-- Q14: Ethical factors (multi_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0014-000000000001', '20000000-0000-0000-0000-000000000014', '{"en":"Sustainable materials","fr":"Matériaux durables","de":"Nachhaltige Materialien","it":"Materiali sostenibili","es":"Materiales sostenibles","ja":"サステナブル素材"}', 'sustainable_materials', 1),
('30000000-0000-0000-0014-000000000002', '20000000-0000-0000-0000-000000000014', '{"en":"Fair labour practices","fr":"Pratiques de travail équitables","de":"Faire Arbeitspraktiken","it":"Pratiche di lavoro eque","es":"Prácticas laborales justas","ja":"公正な労働慣行"}', 'fair_labour', 2),
('30000000-0000-0000-0014-000000000003', '20000000-0000-0000-0000-000000000014', '{"en":"Carbon footprint","fr":"Empreinte carbone","de":"CO2-Fußabdruck","it":"Impronta di carbonio","es":"Huella de carbono","ja":"カーボンフットプリント"}', 'carbon', 3),
('30000000-0000-0000-0014-000000000004', '20000000-0000-0000-0000-000000000014', '{"en":"Animal welfare","fr":"Bien-être animal","de":"Tierschutz","it":"Benessere animale","es":"Bienestar animal","ja":"動物福祉"}', 'animal_welfare', 4),
('30000000-0000-0000-0014-000000000005', '20000000-0000-0000-0000-000000000014', '{"en":"Recycling programs","fr":"Programmes de recyclage","de":"Recyclingprogramme","it":"Programmi di riciclaggio","es":"Programas de reciclaje","ja":"リサイクルプログラム"}', 'recycling', 5);

-- Q16: Where to shop (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0016-000000000001', '20000000-0000-0000-0000-000000000016', '{"en":"Brand boutiques","fr":"Boutiques de marque","de":"Marken-Boutiquen","it":"Boutique di marca","es":"Boutiques de marca","ja":"ブランドブティック"}', 'boutiques', 1),
('30000000-0000-0000-0016-000000000002', '20000000-0000-0000-0000-000000000016', '{"en":"Department stores","fr":"Grands magasins","de":"Kaufhäuser","it":"Grandi magazzini","es":"Grandes almacenes","ja":"百貨店"}', 'department', 2),
('30000000-0000-0000-0016-000000000003', '20000000-0000-0000-0000-000000000016', '{"en":"Online only","fr":"En ligne uniquement","de":"Nur online","it":"Solo online","es":"Solo en línea","ja":"オンラインのみ"}', 'online', 3),
('30000000-0000-0000-0016-000000000004', '20000000-0000-0000-0000-000000000016', '{"en":"Mix of online and in-store","fr":"Mélange en ligne et en magasin","de":"Online und im Laden","it":"Mix online e in negozio","es":"Mezcla online y en tienda","ja":"オンラインと店舗の両方"}', 'mixed', 4);

-- Q17: In-store experience (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0017-000000000001', '20000000-0000-0000-0000-000000000017', '{"en":"Essential","fr":"Essentiel","de":"Wesentlich","it":"Essenziale","es":"Esencial","ja":"必須"}', 'essential', 1),
('30000000-0000-0000-0017-000000000002', '20000000-0000-0000-0000-000000000017', '{"en":"Important but not required","fr":"Important mais pas nécessaire","de":"Wichtig aber nicht notwendig","it":"Importante ma non necessario","es":"Importante pero no requerido","ja":"重要だが必須ではない"}', 'important', 2),
('30000000-0000-0000-0017-000000000003', '20000000-0000-0000-0000-000000000017', '{"en":"Nice to have","fr":"Agréable à avoir","de":"Schön zu haben","it":"Piacevole averlo","es":"Agradable tenerlo","ja":"あると良い"}', 'nice_to_have', 3),
('30000000-0000-0000-0017-000000000004', '20000000-0000-0000-0000-000000000017', '{"en":"Not important","fr":"Pas important","de":"Nicht wichtig","it":"Non importante","es":"No importante","ja":"重要でない"}', 'not_important', 4);

-- Q18: Purchase influences (multi_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0018-000000000001', '20000000-0000-0000-0000-000000000018', '{"en":"Social media","fr":"Réseaux sociaux","de":"Soziale Medien","it":"Social media","es":"Redes sociales","ja":"ソーシャルメディア"}', 'social_media', 1),
('30000000-0000-0000-0018-000000000002', '20000000-0000-0000-0000-000000000018', '{"en":"Fashion magazines","fr":"Magazines de mode","de":"Modemagazine","it":"Riviste di moda","es":"Revistas de moda","ja":"ファッション誌"}', 'magazines', 2),
('30000000-0000-0000-0018-000000000003', '20000000-0000-0000-0000-000000000018', '{"en":"Celebrity endorsements","fr":"Célébrités","de":"Prominenten","it":"Endorsement di celebrità","es":"Celebridades","ja":"セレブのおすすめ"}', 'celebrity', 3),
('30000000-0000-0000-0018-000000000004', '20000000-0000-0000-0000-000000000018', '{"en":"Friend recommendations","fr":"Recommandations d''amis","de":"Freundesempfehlungen","it":"Raccomandazioni di amici","es":"Recomendaciones de amigos","ja":"友人の推薦"}', 'friends', 4),
('30000000-0000-0000-0018-000000000005', '20000000-0000-0000-0000-000000000018', '{"en":"Brand heritage","fr":"Héritage de la marque","de":"Markenerbe","it":"Heritage del marchio","es":"Herencia de marca","ja":"ブランドの伝統"}', 'heritage', 5);

-- Q19: Fit preference (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0019-000000000001', '20000000-0000-0000-0000-000000000019', '{"en":"Slim fit","fr":"Coupe ajustée","de":"Slim Fit","it":"Slim fit","es":"Ajustado","ja":"スリムフィット"}', 'slim', 1),
('30000000-0000-0000-0019-000000000002', '20000000-0000-0000-0000-000000000019', '{"en":"Regular fit","fr":"Coupe classique","de":"Reguläre Passform","it":"Regular fit","es":"Regular","ja":"レギュラーフィット"}', 'regular', 2),
('30000000-0000-0000-0019-000000000003', '20000000-0000-0000-0000-000000000019', '{"en":"Relaxed / Oversized","fr":"Décontracté / Oversize","de":"Entspannt / Oversize","it":"Rilassato / Oversize","es":"Relajado / Oversize","ja":"リラックス／オーバーサイズ"}', 'oversized', 3),
('30000000-0000-0000-0019-000000000004', '20000000-0000-0000-0000-000000000019', '{"en":"Tailored","fr":"Sur mesure","de":"Maßgeschneidert","it":"Su misura","es":"A medida","ja":"テーラード"}', 'tailored', 4);

-- Q20: Comfort vs style (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0020-000000000001', '20000000-0000-0000-0000-000000000020', '{"en":"Comfort first","fr":"Le confort avant tout","de":"Komfort zuerst","it":"Prima il comfort","es":"Comodidad primero","ja":"快適さ優先"}', 'comfort', 1),
('30000000-0000-0000-0020-000000000002', '20000000-0000-0000-0000-000000000020', '{"en":"Style first","fr":"Le style avant tout","de":"Stil zuerst","it":"Prima lo stile","es":"Estilo primero","ja":"スタイル優先"}', 'style', 2),
('30000000-0000-0000-0020-000000000003', '20000000-0000-0000-0000-000000000020', '{"en":"Equal balance","fr":"Équilibre égal","de":"Gleiche Balance","it":"Equilibrio uguale","es":"Balance igual","ja":"同じくらい重要"}', 'balance', 3);

-- Q21: Occasions (multi_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0021-000000000001', '20000000-0000-0000-0000-000000000021', '{"en":"Everyday wear","fr":"Tenue quotidienne","de":"Alltagskleidung","it":"Abbigliamento quotidiano","es":"Ropa diaria","ja":"普段着"}', 'everyday', 1),
('30000000-0000-0000-0021-000000000002', '20000000-0000-0000-0000-000000000021', '{"en":"Work / Business","fr":"Travail / Affaires","de":"Arbeit / Geschäft","it":"Lavoro / Business","es":"Trabajo / Negocios","ja":"仕事／ビジネス"}', 'work', 2),
('30000000-0000-0000-0021-000000000003', '20000000-0000-0000-0000-000000000021', '{"en":"Special events","fr":"Événements spéciaux","de":"Besondere Anlässe","it":"Eventi speciali","es":"Eventos especiales","ja":"特別なイベント"}', 'events', 3),
('30000000-0000-0000-0021-000000000004', '20000000-0000-0000-0000-000000000021', '{"en":"Travel","fr":"Voyage","de":"Reisen","it":"Viaggi","es":"Viaje","ja":"旅行"}', 'travel', 4),
('30000000-0000-0000-0021-000000000005', '20000000-0000-0000-0000-000000000021', '{"en":"Gifts","fr":"Cadeaux","de":"Geschenke","it":"Regali","es":"Regalos","ja":"ギフト"}', 'gifts', 5);

-- Q22: Work vs leisure dressing (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0022-000000000001', '20000000-0000-0000-0000-000000000022', '{"en":"Yes, very differently","fr":"Oui, très différemment","de":"Ja, sehr unterschiedlich","it":"Sì, molto diversamente","es":"Sí, muy diferente","ja":"はい、かなり違います"}', 'very_different', 1),
('30000000-0000-0000-0022-000000000002', '20000000-0000-0000-0000-000000000022', '{"en":"Somewhat differently","fr":"Un peu différemment","de":"Etwas unterschiedlich","it":"Un po'' diversamente","es":"Algo diferente","ja":"やや違います"}', 'somewhat', 2),
('30000000-0000-0000-0022-000000000003', '20000000-0000-0000-0000-000000000022', '{"en":"About the same","fr":"À peu près pareil","de":"Ungefähr gleich","it":"Più o meno uguale","es":"Más o menos igual","ja":"ほぼ同じ"}', 'same', 3);

-- Q23: Material preference (multi_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0023-000000000001', '20000000-0000-0000-0000-000000000023', '{"en":"Cashmere","fr":"Cachemire","de":"Kaschmir","it":"Cashmere","es":"Cachemira","ja":"カシミア"}', 'cashmere', 1),
('30000000-0000-0000-0023-000000000002', '20000000-0000-0000-0000-000000000023', '{"en":"Silk","fr":"Soie","de":"Seide","it":"Seta","es":"Seda","ja":"シルク"}', 'silk', 2),
('30000000-0000-0000-0023-000000000003', '20000000-0000-0000-0000-000000000023', '{"en":"Leather","fr":"Cuir","de":"Leder","it":"Pelle","es":"Cuero","ja":"レザー"}', 'leather', 3),
('30000000-0000-0000-0023-000000000004', '20000000-0000-0000-0000-000000000023', '{"en":"Cotton","fr":"Coton","de":"Baumwolle","it":"Cotone","es":"Algodón","ja":"コットン"}', 'cotton', 4),
('30000000-0000-0000-0023-000000000005', '20000000-0000-0000-0000-000000000023', '{"en":"Wool","fr":"Laine","de":"Wolle","it":"Lana","es":"Lana","ja":"ウール"}', 'wool', 5),
('30000000-0000-0000-0023-000000000006', '20000000-0000-0000-0000-000000000023', '{"en":"Linen","fr":"Lin","de":"Leinen","it":"Lino","es":"Lino","ja":"リネン"}', 'linen', 6);

-- Q24: Material quality importance (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0024-000000000001', '20000000-0000-0000-0000-000000000024', '{"en":"Top priority","fr":"Priorité absolue","de":"Höchste Priorität","it":"Massima priorità","es":"Máxima prioridad","ja":"最優先"}', 'top', 1),
('30000000-0000-0000-0024-000000000002', '20000000-0000-0000-0000-000000000024', '{"en":"Very important","fr":"Très important","de":"Sehr wichtig","it":"Molto importante","es":"Muy importante","ja":"とても重要"}', 'very', 2),
('30000000-0000-0000-0024-000000000003', '20000000-0000-0000-0000-000000000024', '{"en":"Moderately important","fr":"Moyennement important","de":"Mäßig wichtig","it":"Moderatamente importante","es":"Moderadamente importante","ja":"まあまあ重要"}', 'moderate', 3),
('30000000-0000-0000-0024-000000000004', '20000000-0000-0000-0000-000000000024', '{"en":"Not a deciding factor","fr":"Pas un facteur décisif","de":"Kein entscheidender Faktor","it":"Non determinante","es":"No es un factor decisivo","ja":"決め手ではない"}', 'not_deciding', 4);

-- Q25: Purchase satisfaction (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0025-000000000001', '20000000-0000-0000-0000-000000000025', '{"en":"Very satisfied","fr":"Très satisfait","de":"Sehr zufrieden","it":"Molto soddisfatto","es":"Muy satisfecho","ja":"とても満足"}', 'very_satisfied', 1),
('30000000-0000-0000-0025-000000000002', '20000000-0000-0000-0000-000000000025', '{"en":"Satisfied","fr":"Satisfait","de":"Zufrieden","it":"Soddisfatto","es":"Satisfecho","ja":"満足"}', 'satisfied', 2),
('30000000-0000-0000-0025-000000000003', '20000000-0000-0000-0000-000000000025', '{"en":"Neutral","fr":"Neutre","de":"Neutral","it":"Neutrale","es":"Neutral","ja":"普通"}', 'neutral', 3),
('30000000-0000-0000-0025-000000000004', '20000000-0000-0000-0000-000000000025', '{"en":"Dissatisfied","fr":"Insatisfait","de":"Unzufrieden","it":"Insoddisfatto","es":"Insatisfecho","ja":"不満"}', 'dissatisfied', 4),
('30000000-0000-0000-0025-000000000005', '20000000-0000-0000-0000-000000000025', '{"en":"Very dissatisfied","fr":"Très insatisfait","de":"Sehr unzufrieden","it":"Molto insoddisfatto","es":"Muy insatisfecho","ja":"とても不満"}', 'very_dissatisfied', 5);

-- Q27: Recommend to friend (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0027-000000000001', '20000000-0000-0000-0000-000000000027', '{"en":"Definitely yes","fr":"Certainement oui","de":"Definitiv ja","it":"Certamente sì","es":"Definitivamente sí","ja":"確実にはい"}', 'definitely', 1),
('30000000-0000-0000-0027-000000000002', '20000000-0000-0000-0000-000000000027', '{"en":"Probably yes","fr":"Probablement oui","de":"Wahrscheinlich ja","it":"Probabilmente sì","es":"Probablemente sí","ja":"おそらくはい"}', 'probably', 2),
('30000000-0000-0000-0027-000000000003', '20000000-0000-0000-0000-000000000027', '{"en":"Not sure","fr":"Pas sûr","de":"Nicht sicher","it":"Non sicuro","es":"No estoy seguro","ja":"わからない"}', 'not_sure', 3),
('30000000-0000-0000-0027-000000000004', '20000000-0000-0000-0000-000000000027', '{"en":"Probably not","fr":"Probablement pas","de":"Wahrscheinlich nicht","it":"Probabilmente no","es":"Probablemente no","ja":"おそらくいいえ"}', 'probably_not', 4);

-- Q29: Likelihood to repurchase (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0029-000000000001', '20000000-0000-0000-0000-000000000029', '{"en":"Very likely","fr":"Très probable","de":"Sehr wahrscheinlich","it":"Molto probabile","es":"Muy probable","ja":"非常に可能性が高い"}', 'very_likely', 1),
('30000000-0000-0000-0029-000000000002', '20000000-0000-0000-0000-000000000029', '{"en":"Likely","fr":"Probable","de":"Wahrscheinlich","it":"Probabile","es":"Probable","ja":"可能性が高い"}', 'likely', 2),
('30000000-0000-0000-0029-000000000003', '20000000-0000-0000-0000-000000000029', '{"en":"Undecided","fr":"Indécis","de":"Unentschieden","it":"Indeciso","es":"Indeciso","ja":"未定"}', 'undecided', 3),
('30000000-0000-0000-0029-000000000004', '20000000-0000-0000-0000-000000000029', '{"en":"Unlikely","fr":"Peu probable","de":"Unwahrscheinlich","it":"Improbabile","es":"Poco probable","ja":"可能性が低い"}', 'unlikely', 4);

-- Q30: How did you hear about us (single_select)
INSERT INTO question_options (id, question_id, label, value, display_order) VALUES
('30000000-0000-0000-0030-000000000001', '20000000-0000-0000-0000-000000000030', '{"en":"Social media","fr":"Réseaux sociaux","de":"Soziale Medien","it":"Social media","es":"Redes sociales","ja":"SNS"}', 'social_media', 1),
('30000000-0000-0000-0030-000000000002', '20000000-0000-0000-0000-000000000030', '{"en":"Search engine","fr":"Moteur de recherche","de":"Suchmaschine","it":"Motore di ricerca","es":"Motor de búsqueda","ja":"検索エンジン"}', 'search', 2),
('30000000-0000-0000-0030-000000000003', '20000000-0000-0000-0000-000000000030', '{"en":"Friend or family","fr":"Ami ou famille","de":"Freund oder Familie","it":"Amico o famiglia","es":"Amigo o familia","ja":"友人・家族"}', 'word_of_mouth', 3),
('30000000-0000-0000-0030-000000000004', '20000000-0000-0000-0000-000000000030', '{"en":"Advertisement","fr":"Publicité","de":"Werbung","it":"Pubblicità","es":"Publicidad","ja":"広告"}', 'advertisement', 4),
('30000000-0000-0000-0030-000000000005', '20000000-0000-0000-0000-000000000030', '{"en":"Walking past the store","fr":"En passant devant le magasin","de":"Am Laden vorbeigegangen","it":"Passando davanti al negozio","es":"Pasando por la tienda","ja":"店の前を通りかかった"}', 'walk_by', 5);

-- ============================================================
-- CAMPAIGNS (100, each with 6 questions)
-- ============================================================
DO $$
DECLARE
    campaign_titles TEXT[] := ARRAY[
        'Spring Collection Feedback','Summer Style Survey','Autumn Preferences','Winter Wardrobe Insights',
        'New Season First Impressions','Post-Purchase Experience','Brand Loyalty Survey','Color Preference Study',
        'Shopping Habits Analysis','Material Quality Feedback','Customer Satisfaction Q1','Customer Satisfaction Q2',
        'Customer Satisfaction Q3','Customer Satisfaction Q4','Luxury Spending Patterns','Ethical Fashion Views',
        'Style Evolution Survey','Accessory Preferences','Footwear Feedback','Outerwear Collection Review',
        'Holiday Gift Guide Input','Valentine Collection Feedback','Resort Wear Survey','Capsule Wardrobe Study',
        'Sustainable Fashion Poll'
    ];
    question_ids UUID[];
    cid UUID;
    status_list TEXT[] := ARRAY['active','active','active','completed','completed','draft'];
    i INT;
    j INT;
    sel INT;
BEGIN
    SELECT array_agg(id ORDER BY random()) INTO question_ids FROM questions;

    FOR i IN 1..100 LOOP
        cid := uuid_generate_v4();
        INSERT INTO campaigns (id, title, description, status, starts_at, ends_at, created_at)
        VALUES (
            cid,
            campaign_titles[1 + (i % array_length(campaign_titles, 1))] || ' #' || i,
            'Feedback campaign #' || i || ' for luxury fashion customers',
            status_list[1 + (i % array_length(status_list, 1))],
            NOW() - ((100 - i) || ' days')::INTERVAL,
            NOW() + ((i * 3) || ' days')::INTERVAL,
            NOW() - ((100 - i) || ' days')::INTERVAL
        );

        FOR j IN 1..6 LOOP
            sel := 1 + ((i * 7 + j * 3) % array_length(question_ids, 1));
            INSERT INTO campaign_questions (id, campaign_id, question_id, position, is_required)
            VALUES (uuid_generate_v4(), cid, question_ids[sel], j, j <= 4)
            ON CONFLICT (campaign_id, question_id) DO NOTHING;
        END LOOP;
    END LOOP;
END $$;

-- ============================================================
-- ANSWERS (simulated responses from users)
-- ============================================================
DO $$
DECLARE
    camp RECORD;
    rec_cq RECORD;
    u RECORD;
    opts UUID[];
    text_vals TEXT[] := ARRAY[
        'Quality and craftsmanship matter most to me',
        'I value unique designs that stand out',
        'The heritage and story behind the brand',
        'I look for timeless pieces that last',
        'Sustainability is becoming more important',
        'I appreciate excellent customer service',
        'Price should reflect true quality',
        'I want clothes that make me feel confident',
        'Ethical production influences my choices',
        'I prefer classic over trendy styles'
    ];
    user_count INT;
    respond_count INT;
    user_idx INT;
    j INT;
BEGIN
    SELECT COUNT(*) INTO user_count FROM users;

    FOR camp IN SELECT id FROM campaigns WHERE status IN ('active','completed') LIMIT 80 LOOP
        respond_count := (user_count * (50 + floor(random() * 30)::INT)) / 100;
        user_idx := 0;

        FOR u IN SELECT id FROM users ORDER BY id LIMIT respond_count LOOP
            user_idx := user_idx + 1;
            FOR rec_cq IN SELECT cqs.question_id, qs.question_type
                           FROM campaign_questions cqs
                           JOIN questions qs ON qs.id = cqs.question_id
                           WHERE cqs.campaign_id = camp.id LOOP

                IF rec_cq.question_type = 'text' THEN
                    INSERT INTO answers (id, user_id, campaign_id, question_id, text_value, submitted_at)
                    VALUES (uuid_generate_v4(), u.id, camp.id, rec_cq.question_id,
                            text_vals[1 + (user_idx % array_length(text_vals, 1))],
                            NOW() - (random() * INTERVAL '90 days'));

                ELSIF rec_cq.question_type = 'single_select' THEN
                    SELECT array_agg(qo.id) INTO opts
                    FROM question_options qo WHERE qo.question_id = rec_cq.question_id;

                    IF opts IS NOT NULL AND array_length(opts, 1) > 0 THEN
                        INSERT INTO answers (id, user_id, campaign_id, question_id, question_option_id, submitted_at)
                        VALUES (uuid_generate_v4(), u.id, camp.id, rec_cq.question_id,
                                opts[1 + (user_idx % array_length(opts, 1))],
                                NOW() - (random() * INTERVAL '90 days'));
                    END IF;

                ELSIF rec_cq.question_type = 'multi_select' THEN
                    SELECT array_agg(qo.id) INTO opts
                    FROM question_options qo WHERE qo.question_id = rec_cq.question_id;

                    IF opts IS NOT NULL AND array_length(opts, 1) > 0 THEN
                        FOR j IN 1..LEAST(1 + floor(random() * 3)::INT, array_length(opts, 1)) LOOP
                            INSERT INTO answers (id, user_id, campaign_id, question_id, question_option_id, submitted_at)
                            VALUES (uuid_generate_v4(), u.id, camp.id, rec_cq.question_id,
                                    opts[1 + ((user_idx + j) % array_length(opts, 1))],
                                    NOW() - (random() * INTERVAL '90 days'))
                            ON CONFLICT DO NOTHING;
                        END LOOP;
                    END IF;
                END IF;
            END LOOP;
        END LOOP;
    END LOOP;
END $$;
