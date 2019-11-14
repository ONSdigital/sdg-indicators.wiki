# Contents
- [Create a preview site](#createapreviewsite)
- [Create a new post](#createanewpost)
- [Markdown](#markdown)
  - [Headings](#headings)
  - [Emphasis](#emphasis)
  - [Lists](#lists)
  - [Links](#links)
  - [Tables](#tables)
  - [Table of contents](#tableofcontents)
- [Font Awesome symbols](#fontawesomesymbols)
- [Images](#images)
  - [Uploading an image](#uploadinganimage)
  - [Adding an image to your update](#addinganimagetoyourupdate)
- [Previewing your preview site](#previewingyourpreviewsite)

# Create a preview site

1. Go to [sdg-indicators](https://github.com/ONSdigital/sdg-indicators)
2. Click the `Branch: develop` drop-down
3. Create branch by typing in [BRANCH-NAME] and then clicking `Create branch: [BRANCH-NAME]`

[Back to top](#contents)

# Create a new post

1. Make sure the drop down now says `Branch: [BRANCH-NAME]`
2. Click on the `_posts` folder
3. Click `Create new file`
4. Name the file YY-MM-DD-[URL-TEXT].md e.g. 19-10-24-working-with-rdu.md
5. Add content using the following guidance
6. Every file must contain the following:

<pre>
--- 
layout: post
title: Funded work
author: SDGs team
category: "Data partners"
excerpt: 
---
</pre>
7. To save the file, scroll to bottom, make sure `Commit directly to the [BRANCH-NAME] branch.` is selected and click `Commit new file`

[Back to top](#contents)

# Markdown
## Headings

\# heading 1

\## heading 2 - The main heading uses heading 2 so shouldn't be used in actual post; only heading 3 and smaller should be used.

\### heading 3

\#### heading 4

\##### heading 5

# heading 1
## heading 2
### heading 3
#### heading 4
##### heading 5

[Back to top](#contents)

## Emphasis
\*italics*

*italics*

\**bold**

**bold**

\**_italic and bold_**

**_italic and bold_**

\~~strikethrough~~

~~strikethrough~~

[Back to top](#contents)

## Lists
1. First item of ordered list

2. Second item of ordered list

3. Etc...

\* Unordered list item

\* Another unordered list item

\* Etc...

1. First item of ordered list
2. Second item of ordered list
3. Etc...
* Unordered list item
* Another unordered list item
* Etc...

[Back to top](#contents)

## Links
\[link text](www.link-url.com)

[link text](www.link-url.com)

[Back to top](#contents)

## Tables
\|Column 1|Column 2 (centred)|Column 3 (right-aligned)|

\|--------|:--------:|--------:| (use colons to align column text)

\|test    |table     |      1   |

|Column 1|Column 2 (centred)|Column 3 (right-aligned)|
|--------|:--------:|--------:|
|test    |table     |      1   |

[Back to top](#contents)

## Table of contents
\[Item 1](#item1)

\[Item 2](#item2)

- [Item 1](#item1)
- [Item 2](#item2)

### Item 1
### Item 2

To create links to different parts of the document, add square brackets to the text you want to show as a link and then add (#[HEADING-NAME]) next to it as shown in the example above i.e. no caps or spaces

[Back to top](#contents)

## Horizontal lines
Some text

\ ---

Some text

---

[Back to top](#contents)

# Font Awesome symbols
`<i class="fa fa-[SYMBOL-NAME]"></i>`

e.g. `<i class="fa fa-envelope"></i>`

Lots of free symbols which can be found on the [Font Awesome website](https://fontawesome.com/icons?d=gallery)

[Back to top](#contents)

# Images
## Uploading an image
1. Go to [sdg-indicators](https://github.com/ONSdigital/sdg-indicators/)
2. Select [BRANCH-NAME] from `Branch: develop` drop down
3. Click the `public` folder.
4. Click the `blog` folder.
5. Upload the image by clicking `Upload files`

## Adding an image to your update
Use the following code to add an image to your update:
`<img src="http://sdgdev-813006012.eu-west-1.elb.amazonaws.com/[BRANCH-NAME]/public/blogs/[IMAGE-NAME]">`

A number of optional attributes can also be added:
* alt - alternative text for screen readers (NOTE: This should always be used)
* align - left, right or center
* height

Example code with all attributes:

`<img src="http://sdgdev-813006012.eu-west-1.elb.amazonaws.com/rdu_update/public/blogs/RDU_ONS_SDG.png" alt="RDU and ONS logo inside SDG logo" align="right" height="200px">`

[Back to top](#contents)

# Previewing your preview site
To preview your preview site, go to:

http://sdgdev-813006012.eu-west-1.elb.amazonaws.com/[BRANCH-NAME]

[Back to top](#contents)