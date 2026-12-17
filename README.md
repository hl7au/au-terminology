# THO AU
AU Terminology FHIR Implementation Guide

## Building

This IG is authored with [FSH](https://fshschool.org/) and built with SUSHI and the HL7 FHIR IG Publisher, using the HL7 Australia template (`hl7.au.fhir.template`).

The standard IG Publisher scripts (`_genonce`, `_gencontinuous`, `_updatePublisher`) are deliberately not kept in this repository: scripts committed to an IG repository arrive with every pull, and the IG Publisher reports them as a security error. They are not needed by the HL7 CI build or the HL7 AU publication pipeline. To build locally, use one of the following.

**Run the IG Publisher directly.** Download `publisher.jar` from the [IG Publisher releases page](https://github.com/HL7/fhir-ig-publisher/releases) and run it from the root of this repository:

```bash
java -jar publisher.jar -ig .
```

**Use the scripts from a separate folder.** Clone [HL7/ig-publisher-scripts](https://github.com/HL7/ig-publisher-scripts) once, next to your IG repositories, and run the scripts from the IG's folder:

```bash
cd au-terminology
../ig-publisher-scripts/_updatePublisher.sh   # download the IG Publisher
../ig-publisher-scripts/_genonce.sh           # run SUSHI + IG Publisher; output in ./output
```

**Keep local copies.** Copy the scripts from [HL7/ig-publisher-scripts](https://github.com/HL7/ig-publisher-scripts) into the root of this repository. `.gitignore` excludes all `.sh` and `.bat` files, so they stay out of commits.
