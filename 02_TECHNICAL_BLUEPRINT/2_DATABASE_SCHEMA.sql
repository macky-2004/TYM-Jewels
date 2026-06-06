-- The exact spreadsheets/tables where user data will live:
-- Although the app is statically served, define the exact relational SQL schema for the underlying mental model to prepare for future backend scaling.

CREATE TABLE collections (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    folder_path VARCHAR(255) NOT NULL
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    collection_id INT,
    product_code VARCHAR(50) NOT NULL,
    sub_tag VARCHAR(255) DEFAULT 'Hygiene & Premium Quality',
    image_path VARCHAR(255),
    FOREIGN KEY (collection_id) REFERENCES collections(id)
);

CREATE TABLE compliance_rules (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rule_description TEXT NOT NULL
);

INSERT INTO compliance_rules (rule_description) VALUES 
('Zero Advance Booking'),
('Government ID verification managed at the local desk'),
('Medical-grade ultrasonic sanitization (chemical-free) upon return');
-- No bridal combo records allowed

CREATE TABLE feedbacks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(255) NOT NULL,
    collection_name VARCHAR(255) NOT NULL,
    review_text TEXT NOT NULL,
    rating INT DEFAULT 5
);

INSERT INTO feedbacks (customer_name, collection_name, review_text, rating) VALUES
('Aiswarya Ram', 'Attigai', 'Honestly didn’t expect the jewellery to look this premium in real ', 5),
('Kezia Sharon', 'Heritage Choker', 'The attigai set matched my saree perfectly. Everyone kept asking where I got it from ', 5),
('Fathima Sana', 'Jimikki', 'Super easy booking process through WhatsApp. They replied very quickly!', 5),
('Priyalatha S', 'Haram', 'The jewellery was clean, shiny, and packed so neatly.', 5),
('Angel Jasmine', 'Valayal', 'I was scared ordering online at first, but the whole process felt very safe and professional.', 5),
('Aisha N', 'Designer Earring', 'The jimikki collection looked even prettier than the photos ', 5),
('Deepika Chandran', 'Lightweight Vanki', 'Loved how lightweight the ornaments were. Didn’t feel heavy at all during the function.', 5),
('Merlin Shiny', 'Masterpiece', 'The designs gave complete royal vibes without looking overdone ', 5),
('Yasmin Farhana', 'Mogappu', 'Their customer support was so patient while helping me choose designs.', 5),
('Gayathri Vijay', 'Choker', 'The jewellery quality seriously surprised me for this price range.', 5),
('Sneha Mathews', 'Matte Finish Haram', 'Everything from booking to pickup was smooth and stress-free.', 5),
('Zara Parveen', 'Antique Oddiyanam', 'The traditional collections looked very authentic and elegant.', 5),
('Meenakshi Anand', 'Premium Attigai', 'I rented for my engagement and genuinely felt so confident wearing it 🤍', 5),
('Rachel Blessy', 'Safe Sealed', 'The packaging and hygiene maintenance was honestly impressive.', 5),
('Nilofar Nisha', 'Stone Valayal Set', 'The valayal collection looked sooo classy in photos ', 5),
('Harini Priya', 'Mogappu Haram', 'I liked that they explained everything clearly before booking.', 5),
('Christina Ruby', 'Elegant Necklace', 'The jewellery looked luxurious without feeling too flashy.', 5),
('Shabana Begum', 'Traditional Kasu Malai', 'Very trustworthy service and beautiful collections.', 5),
('Anjali Krishna', 'Premium Matt Finish', 'Even my family thought it was real gold at first ', 5),
('Daisy Vinodhini', 'Modern Heritage', 'Will definitely book again for upcoming family functions ', 5);
