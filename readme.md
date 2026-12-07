<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="img/interrupt-wordmark-on-dark.png">
    <img width="300" alt="Interrupt" src="img/interrupt-wordmark.png">
  </picture>
</p>

Interrupt is a community for embedded software makers and professionals alike.

- [Interrupt Slack Channel](https://interrupt-slack.herokuapp.com/)
- [Interrupt Discourse](https://community.memfault.com/)

## Contributing

Interrupt welcomes submissions on embedded software topics.

Prior to getting in touch, you should get yourself acquainted with our
[Code of Conduct](https://interrupt.memfault.com/code-of-conduct).

To submit your content, use the form on our
[Contributing](https://interrupt.memfault.com/contributing) page, or open a pull
request!

## Running

### Docker (Recommended)

Follow the instructions in the
[Install Docker Engine](https://docs.docker.com/engine/install/) according to
your operating system.

Clone the repo, run in docker:

```bash
$ git clone https://github.com/memfault/interrupt.git
$ cd interrupt
$ ./interrupt-server.sh
```

You can now access the server at [http://0.0.0.0:4000](http://0.0.0.0:4000)

### Locally

You'll need:

- Python 3.8 or later
- Ruby 3.3.8

Optionally, to run the linters, you'll need `yarn` (easy way is via
[`volta`](https://volta.sh/)).

#### Install Dependencies

Clone the repo and install Python dependencies:

```bash
$ git clone https://github.com/memfault/interrupt.git
$ cd interrupt
# Setup a virtual environment to avoid cluttering your system
$ python3 -m venv .venv
# Activate the environment
$ source .venv/bin/activate
$ pip install -r requirements.txt
```

The virtual environment can be deactivated with `deactivate`.

We highly recommend setting up a version manager for Ruby, such as `rbenv`.
Follow the instructions [here](https://github.com/rbenv/rbenv) to set it up for
your operating system and install the right version of Ruby.

Install Ruby dependencies:

```bash
# Check that your Ruby version is correct
$ ruby -v
$ bundle install
```

Install `yarn` dependencies (this also installs the git hooks):

```bash
$ yarn install
```

#### Launch

Serve with the following command, which will also open up the site in your
browser:

```bash
$ bundle exec jekyll serve --drafts --livereload --open-url --future
```

## Acknowledgements

Interrupt is based on the Emerald theme by
[Jacopo Rabolini](https://www.jacoporabolini.com/). Emerald is available on
[Github](https://github.com/KingFelix/emerald).

---

Interrupt is sponsored and edited by
[Nordic Semiconductor](https://www.nordicsemi.com/). The Memfault team that
started Interrupt is now part of the
[nRF Cloud](https://nrfcloud.nordicsemi.com/) team at Nordic Semiconductor.
