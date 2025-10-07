# Terraform is Better with TerraGrunt — presentation

We are creating a presentation that's based on the working template. The source is in the *.adoc file, which gets converted into slides using the library "asciidoctor-reveal.js"

The current template shows example of a tiny Ruby presentation, wich animations and so on. 

## New Presentation

This project is a template for a presentations written in asciidoc format, which I love and I am
very familiar with. I would like to use this template to create a 25-minute presentation about
the advantages of using TerraGrunt (https://terragrunt.gruntwork.io/docs/getting-started/
overview/) over using raw Terraform for Infrastructure as Code (IaC) repos. 

When I worked with Terraform we had many folders, each responsible for separate deployment of cloud objects and a separate state file. Some folders depended on others, and in a couple of places
we ended up with circular dependencies between Terraform modules, especially when one was deployed a while ago, and a new module was added later and made dependent on the first.

I would like for you to create about a 25 minute presentation that start with the simplest Terraform Code, then builds up on it to show how you can end up with circular dependencies, and explain how it can turn into a spaghetti code.

## TerraGrunt

TerraGrunt was created as a thin wrapper for Terraform, which solves many issues of a relatively large Terraform repository, provides an opinionated file layout for an IaC repo, and offers many additional features that make Terraform-based codebase a lot easier to use, and in particular a lot easier to reuse for various environments, such as staging, development and production.

You may want to introduce TerraGrunt and shortly after offer several slides defining TerraGrunt's terminology — https://terragrunt.gruntwork.io/docs/getting-started/terminology/ which subsequent slides will dive deeper into.

On the last few slides I'd like to showcase some of the best features of TerraGrunt, such as
"stacks", "includes", "scaffold", "authentication", "hooks".

The second to last slide should summarize the advantages of using TerraGrunt.

## Diagrams

If you are able to produce a well designed UML diagrams comparing dependency direction of pure Terraform Modules, and how TerraGrunt changes it, that would be perfect. Each diagram should animate/appear on the slide, and fade/dissapear on click.

## Other Hero Images

If you can find public domain high resolution images of computer connections, cloud interpretations, etc, it would be great to insert them when appropriate.

## Slide Footers

Each slide should have a 60x60px logo of Fractional.AI (see ./assets/img/fractional_ai_logo.jpeg).

## First Slide

The first slide should have the large font caption: "Terraform & TerraGrunt", wich a smaller subtitle "Match made in Heavens.". Far below that put "By Konstantin Gredeskoul".

## Final slide

The final slide should say in very large font "Thanks!"

Below that should be: "Any Questions?"

And at the bottom, like the first slide, should say "By Konstantin Gredeskoul for Fractional.AI"

## README.md

Please update README.md in the end.



