-- NOTE: The UserID for the answer must be a different user than the Question's UserID.
-- To simplify, a random UserID between 22-42 is selected, assuming it's unlikely to clash
-- often, but for a production system, this validation should be handled by application logic.
-- The AnswerDateAndTime is set 1 to 24 hours after the QuestionDateAndTime.

-- ==============================================================================
-- QuestionID 1: What is the difference between <section> and <div> in HTML5? (1 Answer)
-- QuestionDateAndTime: 2025-04-24 12:34:55.253 | QuestionUserID: 30
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The <section> tag is a **semantic** element used to group related content, often with a heading. The <div> tag is a generic, **non-semantic** container used purely for styling and scripting.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-24 12:34:55.253'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 1, FLOOR(RAND(CHECKSUM(NEWID()))*20));

-- ==============================================================================
-- QuestionID 2: What is the difference between <section> and <div> in HTML5? (4 Answers)
-- QuestionDateAndTime: 2025-04-30 12:37:37.073 | QuestionUserID: 30
-- NOTE: This question is a duplicate of Q1, but answers are provided as per its AnswersCount.
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Use **<section>** when the content could stand on its own or needs to appear in an outline. Use **<div>** for visual grouping or layout helpers.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.073'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 2, FLOOR(RAND(CHECKSUM(NEWID()))*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The key benefit of `<section>` is for **accessibility** and screen readers, helping them understand the document structure.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.073'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 2, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **<div>** is the element of last resort when no other semantic element is appropriate.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.073'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 2, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Modern best practice suggests that if you can use a semantic tag, you should.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.073'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 2, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 3: How to display icon in the browser titlebar using HTML (1 Answer)
-- QuestionDateAndTime: 2025-04-19 12:37:37.077 | QuestionUserID: 27
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('You include a `<link>` tag in the `<head>` section, usually specifying `rel="icon"` or `rel="shortcut icon"` and linking to the file, e.g., `<link rel="icon" type="image/x-icon" href="/favicon.ico">`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-19 12:37:37.077'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 3, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 4: Explain the purpose of the "srcset" attribute in the <img> tag. (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 5: How can I make an HTML element editable by the user? (2 Answers)
-- QuestionDateAndTime: 2024-12-07 12:37:37.077 | QuestionUserID: 39
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Apply the HTML5 global attribute `contenteditable="true"` to any element, such as a `<div>` or `<p>`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-07 12:37:37.077'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 5, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Remember that this only enables editing on the client side; you must use JavaScript to capture and send the changes to the server for persistence.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-07 12:37:37.077'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 5, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 6: What is semantic HTML and why is it important? (3 Answers)
-- QuestionDateAndTime: 2025-11-08 12:37:37.080 | QuestionUserID: 24
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Semantic HTML uses tags that convey the **meaning** or role of the content (like `<article>`, `<nav>`), rather than just its presentation.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-08 12:37:37.080'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 6, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is crucial for **Search Engine Optimization (SEO)**, helping search engines understand the hierarchy and importance of page content.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-08 12:37:37.080'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 6, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Semantic structure improves **accessibility**, allowing screen readers to effectively communicate the structure and meaning of the page to users with visual impairments.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-08 12:37:37.080'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 6, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 7: How to implement client-side form validation using only HTML5 attributes? (2 Answers)
-- QuestionDateAndTime: 2025-08-31 12:37:37.080 | QuestionUserID: 35
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Use attributes like `required`, `type="email"`, `minlength`, `maxlength`, and `min`/`max` on input fields.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-08-31 12:37:37.080'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 7, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `pattern` attribute allows you to use a regular expression to enforce custom input formats, and the browser will handle the error message display.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-08-31 12:37:37.080'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 7, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 8: What are Web Workers and how are they used in HTML? (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 9: How do you create an accessible, collapsible menu structure with HTML? (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 10: Difference between localStorage and sessionStorage in HTML5? (1 Answer)
-- QuestionDateAndTime: 2024-11-16 12:37:37.080 | QuestionUserID: 24
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The primary difference is the lifespan: `localStorage` data persists indefinitely (or until cleared), while `sessionStorage` data is cleared when the user closes the browser tab or window.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-11-16 12:37:37.080'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 10, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 11: Can you embed SVG directly into an HTML document, and how? (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 12: How to use the <picture> element for responsive images? (4 Answers)
-- QuestionDateAndTime: 2025-07-09 12:37:37.083 | QuestionUserID: 42
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `<picture>` element is a container for zero or more `<source>` elements and one `<img>` element.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-09 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 12, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `<source>` tag uses media queries (`media` attribute) or image format checks (`type` attribute) to provide context-specific images.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-09 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 12, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The browser checks each `<source>` element in order and uses the first one that matches the current environment.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-09 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 12, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `<img>` element at the end is mandatory and acts as the default fallback for browsers that don''t support `<picture>` or when no sources match.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-09 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 12, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 13: What is the role of the "defer" and "async" attributes on a script tag? (1 Answer)
-- QuestionDateAndTime: 2025-05-20 12:37:37.083 | QuestionUserID: 29
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Both attributes allow script downloading to occur non-blocking. **`async`** executes as soon as it downloads (order not guaranteed), while **`defer`** executes after the HTML is fully parsed, in the order they appear.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-20 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 13, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 14: What is the CSS box model and its components? (4 Answers)
-- QuestionDateAndTime: 2025-10-24 12:37:37.083 | QuestionUserID: 38
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The box model describes the rectangular boxes generated for elements. The four components, from inside out, are: **Content**, **Padding**, **Border**, and **Margin**.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-24 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 14, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('In the **Standard Box Model**, `width` and `height` only apply to the **Content** area. Padding and Border are *added* to these dimensions.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-24 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 14, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **Margin** creates space around the element, separating it from other elements, and is outside the element''s background color.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-24 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 14, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('To simplify sizing, developers often use `box-sizing: border-box;` which makes `width` and `height` include the padding and border.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-24 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 14, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 15: How does the "float" property work and what is clearfix? (2 Answers)
-- QuestionDateAndTime: 2025-04-21 12:37:37.083 | QuestionUserID: 29
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `float` property moves an element to the left or right, taking it out of the normal document flow and allowing other content (usually text) to wrap around it.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-21 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 15, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **clearfix** is a technique (often using a pseudo-element like `::after` with `clear: both;`) applied to the parent container to force it to expand and contain its floated children, preventing layout collapse.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-21 12:37:37.083'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 15, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 16: Explain CSS specificity and how it is calculated. (4 Answers)
-- QuestionDateAndTime: 2025-04-04 12:37:37.087 | QuestionUserID: 38
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Specificity is the set of rules that determines which CSS styles apply to an element when multiple rules target it.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 16, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is calculated based on four categories in descending order of importance: Inline Styles > IDs > Classes/Attributes/Pseudo-classes > Elements/Pseudo-elements.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 16, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A higher specificity score always overrides a lower one, regardless of the order in the stylesheet.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 16, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `!important` rule breaks the standard specificity calculation and should be avoided in most cases as it makes CSS maintenance difficult.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 16, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 17: What is the purpose of the "display: flex;" property? (4 Answers)
-- QuestionDateAndTime: 2025-01-30 12:37:37.087 | QuestionUserID: 22
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It initializes a **Flex Formatting Context**, enabling a one-dimensional layout (Flexbox) for distributing space and aligning content along a single row or column.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 17, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Flexbox simplifies complex alignment problems, especially **centering items** and ensuring components scale correctly within their container.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 17, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It allows the contents of the container to stretch and shrink dynamically via properties like `flex-grow` and `flex-shrink`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 17, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('By default, flex items lay out in a row (`flex-direction: row;`), but this can be changed to a column.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 17, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 18: How to center a div horizontally and vertically using CSS? (3 Answers)
-- QuestionDateAndTime: 2024-12-02 12:37:37.087 | QuestionUserID: 32
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The modern and recommended way is using **Flexbox** on the parent: `display: flex; justify-content: center; align-items: center;`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-02 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 18, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **CSS Grid** solution is even more concise: `display: grid; place-items: center;` on the parent container.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-02 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 18, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A legacy method uses **absolute positioning** and translation: `position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%);` on the child element.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-02 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 18, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 19: Describe the differences between "em," "rem," and "px" units in CSS. (1 Answer)
-- QuestionDateAndTime: 2025-05-27 12:37:37.087 | QuestionUserID: 27
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**`px`** is an absolute unit (fixed pixel value). **`em`** is relative to the font-size of the **parent element**. **`rem`** is relative to the font-size of the **root HTML element** (and is generally preferred for scalable typography).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-27 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 19, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 20: When should you use CSS Grid over Flexbox? (4 Answers)
-- QuestionDateAndTime: 2025-02-04 12:37:37.087 | QuestionUserID: 40
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Use **CSS Grid** for **two-dimensional** layouts, such as the main page structure (header, sidebar, content, footer) or complex dashboards.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-02-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 20, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Use **Flexbox** for **one-dimensional** layouts, like aligning items in a single row (navigation bar) or column (vertical form fields).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-02-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 20, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Grid is "layout-first"—you define the tracks (rows/columns) before placing the content.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-02-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 20, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('They can often be used together, with Grid handling the overall page skeleton and Flexbox managing alignment within individual Grid cells.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-02-04 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 20, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 21: What is the concept of "BEM" methodology in CSS? (3 Answers)
-- QuestionDateAndTime: 2025-04-30 12:37:37.087 | QuestionUserID: 28
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('BEM stands for **Block**, **Element**, **Modifier**. It is a naming convention that aims to make CSS code more modular, reusable, and explicit about class relationships.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 21, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **Block** is a standalone component (e.g., `.card`), an **Element** is a part of the block (`.card__title`), and a **Modifier** changes its appearance (`.card--disabled`).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 21, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The strict naming prevents reliance on high CSS specificity or location-based styling, reducing the risk of side effects.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-04-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 21, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 22: How do you create a responsive design using CSS Media Queries? (3 Answers)
-- QuestionDateAndTime: 2025-01-06 12:37:37.087 | QuestionUserID: 25
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Media Queries are CSS blocks (`@media screen and (...)`) that apply styles only if a certain condition is true, typically based on screen size or device capabilities.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 22, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('They commonly use `min-width` or `max-width` to define breakpoints, allowing different layouts for mobile, tablet, and desktop views.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 22, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is best practice to adopt a **mobile-first** approach, setting default styles for small screens and then using `min-width` queries for larger screens.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 22, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 23: Explain the "z-index" property and stacking context. (3 Answers)
-- QuestionDateAndTime: 2025-10-23 12:37:37.087 | QuestionUserID: 23
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `z-index` property controls the vertical stacking order of elements that overlap. A higher value means the element is closer to the viewer.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-23 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 23, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It only works on elements that are **positioned** (i.e., they have `position: absolute`, `relative`, `fixed`, or `sticky`).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-23 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 23, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **stacking context** is a three-dimensional concept. Elements within the same stacking context are compared against each other, but an element can only be visually behind another if they are in different contexts.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-23 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 23, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 24: What are CSS variables (custom properties) and how are they used? (2 Answers)
-- QuestionDateAndTime: 2025-11-09 12:37:37.087 | QuestionUserID: 23
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('CSS variables, or **custom properties**, store reusable values like colors or spacing. They are defined with a double-hyphen prefix, usually on the `:root` element: `:root { --primary-color: #336699; }`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-09 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 24, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('They are accessed using the `var()` function: `color: var(--primary-color);`. They respect the cascade and can be redefined within child elements to create local scopes.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-09 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 24, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 25: How to use the "position: sticky;" value in CSS? (1 Answer)
-- QuestionDateAndTime: 2025-07-30 12:37:37.087 | QuestionUserID: 35
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`position: sticky` is a hybrid: the element behaves as `relative` until its viewport offset (defined by `top`, `bottom`, etc.) reaches a threshold, at which point it becomes `fixed` within its nearest scrolling ancestor.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-30 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 25, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 26: Explain the difference between "==" and "===" in JavaScript. (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 27: What is hoisting in JavaScript? (4 Answers)
-- QuestionDateAndTime: 2025-05-06 12:37:37.087 | QuestionUserID: 25
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Hoisting is the JavaScript mechanism where variable and function declarations are conceptually moved to the top of their containing scope during the compilation phase.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 27, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Only the **declaration** is hoisted, not the initialization. This is why `var` variables can be used before they are declared, but their initial value is `undefined`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 27, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Function declarations are hoisted entirely, meaning you can call a function before its definition in the code.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 27, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Variables declared with `let` and `const` are also hoisted, but they enter a "Temporal Dead Zone" (TDZ) and cannot be accessed before initialization, preventing the `undefined` behavior of `var`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.087'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 27, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 28: How do Promises work and when would you use them? (1 Answer)
-- QuestionDateAndTime: 2025-01-16 12:37:37.090 | QuestionUserID: 24
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A Promise is an object representing the eventual completion (or failure) of an asynchronous operation, used to avoid "callback hell" and handle async results with `.then()` for success and `.catch()` for errors.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-16 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 28, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 29: Explain event bubbling and event capturing. (2 Answers)
-- QuestionDateAndTime: 2025-11-13 12:37:37.090 | QuestionUserID: 26
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Event Bubbling** is the default phase where an event starts at the target element and propagates *up* through its ancestors to the `document` root.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-13 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 29, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Event Capturing** is the initial phase where the event travels *down* from the `document` root to the target element. You enable it in `addEventListener` by passing `true` as the third argument.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-13 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 29, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 30: What is a closure in JavaScript and provide an example. (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 31: What are arrow functions and how do they differ from regular functions? (1 Answer)
-- QuestionDateAndTime: 2025-02-05 12:37:37.090 | QuestionUserID: 26
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Arrow functions (`=>`) provide a concise syntax and, most critically, they do not have their own **`this`** context; they lexically inherit `this` from their parent scope, solving common issues with function context binding.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-02-05 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 31, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 32: How does the "this" keyword work in JavaScript? (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 33: Describe the purpose of the `async/await` keywords. (1 Answer)
-- QuestionDateAndTime: 2025-03-27 12:37:37.090 | QuestionUserID: 40
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`async/await` are used to write asynchronous, promise-based code as if it were synchronous, making it much more readable and easier to handle flow control and error handling (`try...catch`).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-27 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 33, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 34: What is the Event Loop in JavaScript? (3 Answers)
-- QuestionDateAndTime: 2025-09-19 12:37:37.090 | QuestionUserID: 27
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The Event Loop is the execution model that enables non-blocking I/O operations by continually checking if the Call Stack is empty.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-09-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 34, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('If the Call Stack is empty, it moves functions from the Task Queue (or Microtask Queue) to the Call Stack for execution.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-09-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 34, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is fundamental to JavaScript concurrency, ensuring that the single main thread is never blocked by asynchronous operations.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-09-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 34, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 35: How do you deep copy an object in JavaScript? (4 Answers)
-- QuestionDateAndTime: 2025-03-10 12:37:37.090 | QuestionUserID: 22
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The simplest but flawed method is `JSON.parse(JSON.stringify(original))`. It works for plain objects but fails on functions, `Date` objects, and circular references.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-10 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 35, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The modern, standard-compliant way is using `structuredClone(original)`, which handles a wider array of data types, including circular references, reliably.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-10 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 35, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For full-featured, robust deep cloning that supports custom classes and prototypes, a utility library function like `_.cloneDeep` from Lodash is often necessary.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-10 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 35, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Shallow copies (e.g., using the spread operator `{...obj}`) only copy the top-level properties; nested objects still point to the same memory location.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-10 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 35, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 36: What is destructuring assignment in ES6? (4 Answers)
-- QuestionDateAndTime: 2024-12-19 12:37:37.090 | QuestionUserID: 37
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Destructuring is a syntax that allows you to unpack values from arrays or properties from objects into distinct variables.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 36, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For objects, you use curly braces `{}` to extract properties by name: `const { firstName } = user;`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 36, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For arrays, you use square brackets `[]` to extract values by position: `const [first, second] = arr;`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 36, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is often used to simplify extracting values from function arguments or configuration objects.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 36, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 37: Explain the concept of immutability in programming. (1 Answer)
-- QuestionDateAndTime: 2025-09-30 12:37:37.090 | QuestionUserID: 31
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Immutability means that once a piece of data (like an object or array) is created, it cannot be changed. Any operation that would "modify" it instead returns a new, modified copy, leaving the original data intact.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-09-30 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 37, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 38: What is the spread operator (`...`) and rest parameters? (4 Answers)
-- QuestionDateAndTime: 2025-07-08 12:37:37.090 | QuestionUserID: 23
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `...` syntax serves two roles depending on context: **Spread** and **Rest**.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-08 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 38, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **Spread Operator** is used in array or object literals and function calls to unpack iterable elements: `const newArr = [...oldArr, 4];`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-08 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 38, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Rest Parameters** are used in function definitions to collect all remaining arguments into a single array: `function logArgs(first, ...rest) { ... }`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-08 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 38, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The primary goal of both is to facilitate working with arrays/objects and variable numbers of function arguments.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-08 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 38, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 39: How to handle errors using the `try...catch` block? (4 Answers)
-- QuestionDateAndTime: 2025-03-29 12:37:37.090 | QuestionUserID: 39
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `try` block encloses the code where you anticipate an exception or error might be thrown.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-29 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 39, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `catch` block receives the error object if an exception occurs in the `try` block, allowing you to gracefully handle it (e.g., logging or displaying a fallback message).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-29 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 39, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The optional `finally` block executes after `try` and `catch` have completed, regardless of whether an exception was thrown or handled. It is typically used for cleanup code.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-29 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 39, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For asynchronous code using `async/await`, you wrap the `await` call inside a standard `try...catch` block.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-29 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 39, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 40: What is the difference between a struct and a class in C#? (4 Answers)
-- QuestionDateAndTime: 2025-05-19 12:37:37.090 | QuestionUserID: 35
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **Class** is a **reference type** and is allocated on the managed heap; a **Struct** is a **value type** and is allocated on the stack (or inline if part of a class).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 40, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Classes support inheritance; structs do not (though both can implement interfaces).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 40, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Structs are generally recommended for small objects (ideally less than 16 bytes) that represent a single value, where value semantics (copying the data) is desired.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 40, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('When you pass a class instance, you pass the reference; when you pass a struct instance, you pass a copy of its data.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-19 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 40, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 41: Explain the concept of boxing and unboxing. (2 Answers)
-- QuestionDateAndTime: 2025-03-14 12:37:37.090 | QuestionUserID: 34
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Boxing** is the process of converting a value type (like `int` or `struct`) to the reference type `object` or to any interface type it implements. This allocates memory on the heap and copies the value.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-14 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 41, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Unboxing** is the explicit conversion of an `object` back to a value type. Both boxing and unboxing introduce performance overhead and should be minimized.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-14 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 41, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 42: What are delegates in C# and how are they used? (4 Answers)
-- QuestionDateAndTime: 2024-12-07 12:37:37.090 | QuestionUserID: 32
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A delegate is a **type-safe function pointer**. It holds a reference to a method, allowing you to pass methods as arguments to other methods.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-07 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 42, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Delegates are the foundation for the C# event system, enabling the Observer pattern where one object can notify others when an action occurs.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-07 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 42, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('C# provides built-in generic delegates like `Action` (for methods with no return value) and `Func` (for methods that return a value).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-07 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 42, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('They support **multicasting**, meaning a single delegate instance can hold references to multiple methods, which are all called when the delegate is invoked.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-12-07 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 42, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 43: Describe the purpose of the `using` statement in C#. (1 Answer)
-- QuestionDateAndTime: 2025-06-24 12:37:37.090 | QuestionUserID: 42
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `using` statement guarantees that the `Dispose()` method of an object (which must implement the `IDisposable` interface) is called when the code block finishes, ensuring proper release of unmanaged resources like file streams or database connections.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-06-24 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 43, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 44: What is LINQ and what are its key components? (2 Answers)
-- QuestionDateAndTime: 2025-10-12 12:37:37.090 | QuestionUserID: 29
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('LINQ stands for **Language Integrated Query**. It is a set of technologies that introduces native data querying capabilities directly into the C# and VB.NET languages.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-12 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 44, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Key components include standard query operators (like `Where`, `Select`, `OrderBy`), two syntax forms (query syntax and method syntax), and providers (e.g., LINQ to Objects, LINQ to SQL, LINQ to Entities).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-12 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 44, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 45: Explain the difference between `interface` and `abstract class`. (2 Answers)
-- QuestionDateAndTime: 2025-07-16 12:37:37.090 | QuestionUserID: 31
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A class can implement **multiple interfaces** but can only inherit from **one abstract class**.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-16 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 45, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('An **Abstract Class** can have concrete methods, fields, and constructors, defining the identity of a class family. An **Interface** defines a contract/capability and primarily contains only method/property signatures.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-07-16 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 45, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 46: How does garbage collection work in the .NET Framework? (2 Answers)
-- QuestionDateAndTime: 2025-03-24 12:37:37.090 | QuestionUserID: 26
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **Garbage Collector (GC)** automatically manages memory by reclaiming space occupied by objects that are no longer accessible or referenced by the application (unreachable objects).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-24 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 46, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It uses a **generational approach** (Gen 0, Gen 1, Gen 2) to optimize performance. New objects are in Gen 0, and longer-lived objects are promoted to higher generations, making collection faster by focusing on the short-lived objects in Gen 0.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-24 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 46, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 47: What is the significance of the `async` and `await` keywords in C#? (3 Answers)
-- QuestionDateAndTime: 2025-05-21 12:37:37.090 | QuestionUserID: 36
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('They enable asynchronous programming, allowing code that performs long-running operations (like I/O or network requests) to run in the background without blocking the calling thread.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-21 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 47, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **`async`** keyword marks a method as asynchronous, enabling the use of `await` inside it and implicitly wrapping its return value in a `Task` or `Task<T>` if needed.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-21 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 47, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **`await`** keyword pauses the execution of the asynchronous method until the awaited task is complete, yielding control back to the caller thread so it can perform other work.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-21 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 47, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 48: What is the Nullable value type (`?`) in C#? (3 Answers)
-- QuestionDateAndTime: 2025-10-12 12:37:37.090 | QuestionUserID: 24
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The Nullable value type (e.g., `int?` or `DateTime?`) is a struct that allows a value type to hold its normal range of values **plus** an additional `null` value.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-12 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 48, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is primarily used when value types need to represent missing data, such as mapping to nullable columns in a database.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-12 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 48, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A nullable type has two read-only properties: `HasValue` (a boolean) and `Value` (the underlying value). Accessing `Value` when `HasValue` is false throws an exception.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-12 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 48, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 49: Describe the four pillars of Object-Oriented Programming (OOP) in C#. (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 50: What is a custom attribute and how do you create one? (4 Answers)
-- QuestionDateAndTime: 2025-05-06 12:37:37.090 | QuestionUserID: 24
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A custom attribute is a class that inherits from `System.Attribute`. It is used to add declarative, metadata-like information to code elements (classes, methods, fields, etc.).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 50, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('You create one by defining a public class that derives from `Attribute` (by convention, the class name ends with "Attribute").', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 50, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Attributes themselves don''t execute code; they are passively stored until read at runtime using **Reflection**.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 50, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `[AttributeUsage]` attribute is used on the custom attribute class to specify which code elements it can be applied to.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-05-06 12:37:37.090'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 50, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 51: Explain the concept of Reflection in C#. (1 Answer)
-- QuestionDateAndTime: 2025-01-15 12:37:37.093 | QuestionUserID: 33
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Reflection is the process of examining the metadata of an assembly at runtime. It allows you to inspect types, methods, fields, and properties, and even invoke methods or create objects dynamically.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-01-15 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 51, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 52: What are extension methods and provide an example. (1 Answer)
-- QuestionDateAndTime: 2025-06-18 12:37:37.093 | QuestionUserID: 34
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Extension methods allow you to "add" new methods to existing types without modifying the type itself, using the `this` keyword on the first parameter of a static method within a static class.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-06-18 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 52, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 53: How do you implement Dependency Injection in C#? (4 Answers)
-- QuestionDateAndTime: 2024-11-30 12:37:37.093 | QuestionUserID: 35
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Dependency Injection (DI) is a pattern that allows an object to receive its dependencies from an external source (often an IoC container), achieving loose coupling.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-11-30 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 53, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The most common form is **Constructor Injection**, where dependencies (usually interfaces) are passed via the class constructor.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-11-30 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 53, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('In ASP.NET Core, DI is implemented using the built-in IoC container, where services are registered in the `ConfigureServices` method (or `Program.cs` in newer versions).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-11-30 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 53, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('DI greatly improves **testability**, as you can inject mock implementations of dependencies during unit testing.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2024-11-30 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 53, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 54: HTML: What is the purpose of the `<details>` and `<summary>` tags? (3 Answers)
-- QuestionDateAndTime: 2025-11-05 12:37:37.093 | QuestionUserID: 24
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `<details>` tag creates a disclosure widget, allowing the user to show or hide content on demand.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 54, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `<summary>` tag provides the visible heading or caption for the content within the `<details>` block, acting as the toggle switch.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 54, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('This combination provides built-in accessibility and functionality (like an accordion or FAQ item) without needing any JavaScript.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 54, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 55: CSS: How to use pseudo-elements like `::before` and `::after`? (2 Answers)
-- QuestionDateAndTime: 2025-10-26 12:37:37.093 | QuestionUserID: 42
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Pseudo-elements (`::before`, `::after`) create content that is not actually in the HTML document. They are positioned just inside the element''s content box.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-26 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 55, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('They require the `content` property to be set (even to an empty string `""`). They are often used for purely decorative purposes, like icons, clearfixes, or complex border effects.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-10-26 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 55, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 56: JS: What is the difference between `let`, `const`, and `var`? (2 Answers)
-- QuestionDateAndTime: 2025-11-03 12:37:37.093 | QuestionUserID: 22
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**`var`** is function-scoped and subject to hoisting problems. **`let`** and **`const`** are block-scoped (limited to the surrounding curly braces `{}`) and were introduced to address `var`''s issues.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-03 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 56, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The difference between `let` and `const` is mutability: `let` can be reassigned later, while `const` must be initialized at declaration and cannot be reassigned (though the properties of an object or array declared with `const` can still be changed).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-11-03 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 56, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 57: C#: How to create a generic method? (4 Answers)
-- QuestionDateAndTime: 2025-03-05 12:37:37.093 | QuestionUserID: 41
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A generic method is a method declared with type parameters, allowing it to operate on data of various types while maintaining type safety.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 57, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('You define a type parameter by enclosing it in angle brackets (`<T>`) after the method name, e.g., `public void Swap<T>(ref T a, ref T b)`.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 57, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Constraints** (`where T : class`, `where T : struct`, etc.) are often added to restrict the types that can be used for the type parameter, ensuring the method can call specific members.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 57, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Generics improve code reusability and performance by avoiding boxing/unboxing that might occur with non-generic methods accepting `object` parameters.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-03-05 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 57, FLOOR(RAND()*(20)));

-- ==============================================================================
-- QuestionID 58: HTML: What is a data- attribute? (0 Answers)
-- ==============================================================================

-- ==============================================================================
-- QuestionID 59: CSS: Explain the property `box-sizing: border-box;` (3 Answers)
-- QuestionDateAndTime: 2025-09-26 12:37:37.093 | QuestionUserID: 32
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`box-sizing: border-box;` changes the CSS box model so that the `width` and `height` properties include both the **padding** and the **border** of the element.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-09-26 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 59, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('This model makes layout calculation much more intuitive for developers because adding padding or a border no longer makes the element exceed its defined dimensions.', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-09-26 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 59, FLOOR(RAND()*(20)));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The main choice depends on whether you want the element to reserve its spot on the page (`visibility: hidden;`) or collapse the surrounding layout (`display: none;`).', DATEADD(hour, CAST(RAND(CHECKSUM(NEWID()))*23 + 1 AS INT), '2025-08-28 12:37:37.093'), FLOOR(RAND(CHECKSUM(NEWID()))*(42-22+1))+22, 63, FLOOR(RAND()*(20)));