-- Due to randomization, the specific AnswerCount and UserID for each question
-- are based on the randomized values generated in the previous script.
-- Note: The UserId for the answer must be different from the UserId for the question.
-- For simplicity and adherence to the requirement, the UserID is re-randomized for each answer.

-- ==============================================================================
-- QuestionID 1: What is the difference between <section> and <div> in HTML5? (AnswersCount: 5)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The <section> tag is a semantic element used to group related content, often with a heading. The <div> tag is a generic container with no semantic meaning.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 1, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Use <section> when the content is logically separate and you might want to syndicate it; use <div> for styling and scripting purposes when no semantic container is appropriate.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 1, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A key difference is that <section> impacts the document outline in HTML5, while <div> does not.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 1, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Think of <section> as a thematic grouping of content, whereas <div> is purely structural or layout oriented.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 1, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Best practice is to only use a <div> when no other semantic HTML element (like <header>, <article>, <section>, etc.) is suitable.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 1, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 2: How to display icon in the browser titlebar using HTML (AnswersCount: 4)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('You use the `<link>` tag within the `<head>` section, specifying `rel="icon"` and the path to your image in the `href` attribute. Example: `<link rel="icon" type="image/png" href="/favicon.png">`', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 2, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The traditional filename for this icon is `favicon.ico`, though modern browsers support PNG and SVG formats as well.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 2, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Ensure your icon is small (e.g., 16x16 or 32x32 pixels) for best results in the title bar/tab.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 2, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For Apple devices, you may also need a line like `<link rel="apple-touch-icon" href="/apple-touch-icon.png">`', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 2, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 3: Explain the purpose of the "srcset" attribute in the <img> tag. (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`srcset` is used to define a list of image sources along with a descriptor (width or pixel density) so the browser can choose the most appropriate image for the current viewport and device.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 3, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It addresses responsive design, ensuring smaller, bandwidth-saving images are loaded on mobile devices, and higher resolution images are used on Retina or high-DPI screens.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 3, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('When paired with the `sizes` attribute, it gives the browser information about the image layout size, allowing it to select the best source from the `srcset` list.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 3, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 4: How can I make an HTML element editable by the user? (AnswersCount: 1)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('You can add the HTML5 global attribute `contenteditable="true"` to any element (like a `<div>`, `<p>`, or `<span>`) to allow the user to modify its content directly in the browser.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 4, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 5: What is semantic HTML and why is it important? (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Semantic HTML uses tags that convey the meaning of their content (e.g., `<article>`, `<header>`) rather than just how the content looks (e.g., `<div>`).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 5, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is important for accessibility (screen readers), SEO, and maintainability, as it gives context to both browsers and developers.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 5, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 6: How to implement client-side form validation using only HTML5 attributes? (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Use attributes like `required`, `pattern` (for RegEx matching), `type` (e.g., `email`, `url`), `minlength`, `maxlength`, `min`, and `max`.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 6, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The browser automatically checks these constraints upon form submission and displays built-in error messages if they fail.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 6, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('You can use the `novalidate` attribute on the `<form>` tag if you temporarily need to bypass client-side validation.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 6, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 9: Difference between localStorage and sessionStorage in HTML5? (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The main difference is persistence: data in `localStorage` persists even after the browser is closed, while data in `sessionStorage` is cleared when the browser tab is closed.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 9, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Both store data client-side and operate on a per-origin basis, but `sessionStorage` is specific to the protocol of the current window.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 9, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 13: What is the CSS box model and its components? (AnswersCount: 1)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The CSS box model describes how elements are rendered on a page. It consists of four components: **Content**, **Padding** (space around the content), **Border** (the line around padding), and **Margin** (space outside the border).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 13, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 14: How does the "float" property work and what is clearfix? (AnswersCount: 5)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `float` property positions an element horizontally and makes it a block-level element, shifting it as far left or right as possible within its container.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 14, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Floating an element takes it out of the normal document flow, which can cause the parent container to collapse (its height becomes 0).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 14, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **clearfix** is a technique, usually applied to the parent container, that forces it to properly enclose its floating child elements, preventing collapse.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 14, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The modern and preferred way to handle layout (instead of float/clearfix) is using Flexbox or CSS Grid.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 14, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The standard modern clearfix technique uses the `::after` pseudo-element with `content: ""; display: table; clear: both;`', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 14, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 16: What is the purpose of the "display: flex;" property? (AnswersCount: 4)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Setting `display: flex;` on a container turns it into a **Flex Container**, enabling a one-dimensional layout system to arrange, align, and distribute space among its items.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 16, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Its main purpose is to make managing item alignment and spacing much easier and more predictable, especially for complex navigation and components.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 16, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is primarily used for distributing content in a single line or column (one-dimensional layout).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 16, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Flexbox simplifies centering elements, which was historically challenging in CSS.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 16, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 17: How to center a div horizontally and vertically using CSS? (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The easiest modern way is using Flexbox on the parent container: `display: flex; justify-content: center; align-items: center;`.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 17, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Alternatively, for absolute positioning: set the child element to `position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%);`.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 17, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 21: Explain the "z-index" property and stacking context. (AnswersCount: 5)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `z-index` property specifies the stack order of an element. An element with a higher `z-index` is placed in front of an element with a lower one.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 21, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`z-index` only works on elements that have a `position` value of `absolute`, `fixed`, or `relative` (or `sticky`).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 21, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A **stacking context** is a conceptual three-dimensional layer of elements. Elements within the same stacking context are compared against each other using their `z-index`.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 21, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Elements only compete for stack order with siblings within their immediate stacking context, not across the entire page.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 21, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('New stacking contexts can be created by properties like `opacity` less than 1, `transform` other than `none`, or `will-change` (in modern CSS).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 21, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 23: How to use the "position: sticky;" value in CSS? (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`position: sticky;` is a hybrid of `relative` and `fixed`. The element is treated as relatively positioned until it scrolls to a specified offset (e.g., `top: 0`), at which point it becomes fixed.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 23, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It requires at least one offset property (`top`, `bottom`, `left`, or `right`) to define the "sticking" point.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 23, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 24: Explain the difference between "==" and "===" in JavaScript. (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**`==` (Abstract Equality)** checks if the two values are equal after performing necessary type coercion (conversion). For example, `5 == "5"` is true.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 24, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**`===` (Strict Equality)** checks if the two values are equal **without** type coercion. It requires both the value and the type to be the same. For example, `5 === "5"` is false.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 24, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is best practice to use `===` unless you specifically need the behavior of type coercion, as it avoids unexpected bugs.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 24, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 26: How do Promises work and when would you use them? (AnswersCount: 1)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A Promise is an object representing the eventual completion (or failure) of an asynchronous operation. You use them to handle async results more cleanly than traditional callbacks, chaining actions with `.then()` and catching errors with `.catch()`.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 26, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 27: Explain event bubbling and event capturing. (AnswersCount: 4)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Event Bubbling** is the default behavior where an event triggered on an inner element (e.g., a button) propagates *up* to its parent elements in the DOM tree.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 27, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Event Capturing** (or trickling) is the opposite phase where the event travels *down* from the window to the target element before bubbling begins.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 27, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Most common event handling (like `addEventListener` without the third argument) uses the **bubbling** phase.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 27, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Capturing is rarely used but is helpful if you need to intercept an event before it reaches the deeply nested target element.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 27, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 29: What are arrow functions and how do they differ from regular functions? (AnswersCount: 1)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Arrow functions (`=>`) provide a concise syntax and, most importantly, they do not have their own `this` context. Instead, they inherit `this` from the parent scope (lexical `this`), solving a common pain point in JavaScript.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 29, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 32: How do you deep copy an object in JavaScript? (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The simplest but often discouraged method is `JSON.parse(JSON.stringify(obj))`. This fails with functions, Dates, RegEx, and other complex types.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 32, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For modern environments, use the structured clone algorithm via `const copy = structuredClone(obj)`. This is the most reliable way to deep copy objects safely.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 32, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('For complex objects, you typically need to use a dedicated third-party library function (like `lodash.cloneDeep`) to handle all edge cases.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 32, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 34: Explain the concept of immutability in programming. (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Immutability means that once a data structure (like an object or array) is created, it cannot be changed. Any operation that appears to modify it actually returns a brand new instance.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 34, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is important because it simplifies tracking state changes, makes code thread-safe, and prevents unexpected side effects.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 34, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 35: What is the spread operator (`...`) and rest parameters? (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **Spread Operator** unpacks elements of an array or object into a list of arguments for a function call, or into elements of a new array/object literal. Example: `[...arr1, ...arr2]`', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 35, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Rest Parameters** collect all remaining function arguments into a single array. This is used in the function definition. Example: `function sum(first, ...rest) { ... }`', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 35, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The syntax (`...`) is the same, but the spread operator is used in function calls or array/object creation, while rest parameters are used in function declarations.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 35, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 36: How to handle errors using the `try...catch` block? (AnswersCount: 5)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `try` block contains the code that might throw an error. If an error occurs, the execution immediately jumps to the `catch` block.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 36, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The `catch` block takes an error object as an argument, allowing you to gracefully handle the error (e.g., logging it or showing a user message).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 36, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('An optional `finally` block will execute code after `try` and `catch` blocks have finished, regardless of whether an error was thrown or caught. This is useful for cleanup.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 36, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('`try...catch` is primarily for synchronous code. For asynchronous errors (like rejected Promises), you should use `.catch()` or `try...catch` within an `async` function.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 36, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('In `async/await` code, `await` turns the asynchronous operation into something that behaves synchronously, allowing the standard `try...catch` to handle rejected promises.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 36, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 37: What is the difference between a struct and a class in C#? (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Classes** are **reference types** stored on the heap, and variables hold a reference to the data. **Structs** are **value types** stored on the stack (or inline in a reference type), and variables hold the data itself.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 37, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Classes support inheritance; structs do not (though they can implement interfaces). Structs should generally be used for small data structures that represent a single value.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 37, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 38: Explain the concept of boxing and unboxing. (AnswersCount: 4)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Boxing** is the process of converting a value type (like an `int` or a `struct`) to the reference type `object` or to any interface type implemented by the value type.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 38, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Boxing involves allocating memory on the heap and copying the value type data into the new object. This is a performance overhead.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 38, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('**Unboxing** is the explicit process of converting a boxed `object` back to the original value type.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 38, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is important to avoid excessive boxing and unboxing in performance-critical code due to the memory allocation and copying required.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 38, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 42: Explain the difference between `interface` and `abstract class`. (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('An **Abstract Class** can have concrete method implementations and state (fields/properties), while a C# **Interface** only defines a contract (members without implementation, until C# 8).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 42, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A class can inherit from only one abstract class but can implement multiple interfaces (C# does not support multiple inheritance for classes).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 42, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Abstract classes are best for defining the identity of a family of objects and sharing base functionality, while interfaces are best for defining capabilities/contracts across different types.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 42, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 43: How does garbage collection work in the .NET Framework? (AnswersCount: 3)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The **Garbage Collector (GC)** automatically manages memory by tracking and cleaning up objects that are no longer referenced by the application (unreachable objects).', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 43, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The GC uses a generational approach (Gen 0, Gen 1, Gen 2). Newly created objects go into Gen 0, and if they survive a collection cycle, they move to the next generation. This speeds up collection by focusing on short-lived objects.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 43, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The GC also compacts the heap after collection, which reduces fragmentation and improves memory locality.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 43, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 45: What is the Nullable value type (`?`) in C#? (AnswersCount: 2)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The Nullable type, denoted by a question mark (e.g., `int?`), allows a value type (which normally cannot be null) to represent the full range of its possible values, plus an additional `null` value.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 45, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('It is primarily used when dealing with databases, where columns that map to value types (like integers) might allow nulls.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 45, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 47: What is a custom attribute and how do you create one? (AnswersCount: 1)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('A custom attribute is a special class that inherits from `System.Attribute`. It provides a way to add declarative information to code elements (assemblies, classes, methods, properties, etc.) that can be queried at runtime using Reflection.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 47, FLOOR(RAND()*20));

-- ==============================================================================
-- QuestionID 50: How do you implement Dependency Injection in C#? (AnswersCount: 4)
-- ==============================================================================
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('Dependency Injection (DI) is a design pattern used to achieve Inversion of Control (IoC) between classes and their dependencies. Instead of a class creating its dependencies, they are "injected" from an external source.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 50, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The most common implementation in modern C# applications (especially ASP.NET Core) uses the built-in **IoC container** which handles the registration and resolution of service lifetimes.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 50, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('The most common type of DI is **Constructor Injection**, where dependencies are passed as parameters to the class constructor.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 50, FLOOR(RAND()*20));
INSERT INTO [dbo].[Answers] ([AnswerText], [AnswerDateAndTime], [UserID], [QuestionID], [VotesCount]) VALUES
('DI greatly enhances testability, as it allows you to inject mock or fake implementations of services for unit testing.', DATEADD(hour, CAST(RAND()*12 AS INT) + 1, GETDATE()), FLOOR(RAND()*(42-22+1))+22, 50, FLOOR(RAND()*20));