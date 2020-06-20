# Cobalt Registry
This Git repo represents the source-of-truth
for the registry of projects, metrics and
reports for the Cobalt telemetry system.

## Background
Cobalt is a system for telemetry with built-in privacy. It is a pipeline
for collecting metrics data from user-owned devices in the field and
producing aggregate reports. A software or hardware developer would use
Cobalt to learn about their products in order to make them better.

In order to use Cobalt, a developer must register a *project*. Within
the project a developer must register one or more *metrics*. Within
a metric a developer must register one or more *reports*. These registrations
all involve entries into .yaml files in this repository.

## Instructions
You will need a project, one or more metrics, and one or more reports.

### Register a project
If you are part of a team that is already using Cobalt you likely can use
your team's existing project. Projects are grouped into *Customers*. A
customer represents a larger organization consisting of many teams. For
example, as of this writing, *Fuchsia* is a customer representing the
group of people and projects involved in developing the Fuchisa operating
system. Within the Fuchsia customer there are several projects such
as *connectivity_wlan* and *local_storage*.

The list of customers and projects is in
[projects.yaml](https://fuchsia.googlesource.com/cobalt-registry/+/refs/heads/master/projects.yaml).
Add a new
customer or project to that file as necessary.

Associated with each customer there is a directory in this repo and associated
with each project there is a directory below the parent customer directory.
If you create a new project you must also create a new project directory of the
same name.

### Register a metric
Within your project's directory (see **Register a project** above) there must
be a file named `metrics.yaml`. This is where you register you metrics and
reports. If you just created a new project you should now create `metrics.yaml`.
In this case you can copy one of the `metrics.yaml` files from one of the
other projects to use as a template.
Inside of `metrics.yaml` you create a new entry for your new metric. You
must give your new metrics a name distinct from the names of the other
metrics in the file and you must assign it the next available integer
ID.

