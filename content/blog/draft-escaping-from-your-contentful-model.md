+++
title = "Escape from your contentful model"
draft = true

[taxonomies]
categories = ["software-development"]
tags = ["contentful", "GNU Make"]
+++
Pretty Large model
Grown over the years
Different departments own concerns
omnichannel
Reuse
Different views same data

At my current 'job' we're using Contentful as our main content management system for many web activities.
When I first started I heard complaints about Contentul, soon it turned out these complaints were not so much about the system itself as well as the way it was set up.
The content model was a bit messy and there was much duplication.

Then an internal application of a different department had to be rebuilt. It was decided to move all content from that system to contentful.
When (lots of!) content had been entered it turned out there was lots of overlap with existing content only the format and structure was very different.

An example is telephone numbers, let's say content model has 
 - telephone_nr
 
 while content model had:
 
 - primary_tel_nr
 - alternative_tel_nr
 
Where both content models were dealing with the same thing apparently the other department managed to gather more than one number or even differenover the years
