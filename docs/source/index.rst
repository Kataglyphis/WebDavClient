WebDavClient documentation
==========================

.. rst-class:: hero-section

WebDavClient is a Python library that lists a WebDAV folder and downloads it, with every file written
atomically and every remote path checked. It ships compiled wheels for Linux and Windows, with and
without the GIL.

New here? :doc:`getting-started` installs it and shows the calls; the README page holds the
shortest example.

.. grid:: 2
   :gutter: 2

   .. grid-item-card:: Getting started
      :link: getting-started
      :link-type: doc

      Install a release wheel or the source; usage, tests and static analysis.

   .. grid-item-card:: API
      :link: webdavclient
      :link-type: doc

      ``WebDavClient`` lists a WebDAV folder over PROPFIND and downloads it, logging
      through Loguru. The binary wheels compile every module with Cython; the API is
      typed.


.. toctree::
   :maxdepth: 2
   :hidden:

   README
   getting-started
   webdavclient
   ci
   development
   CHANGELOG

Tests and coverage
==================

Published with the docs by the Linux x64 lane, from the image's pinned CPython; the
free-threaded report is its X.Yt twin.

* `Coverage report (HTML) <_static/coverage/index.html>`_ and `(XML) <_static/coverage.xml>`_
* `Test report <_static/test_results/pytest-report.html>`_
* `Free-threaded test report <_static/test_results/pytest-report-free-threaded.html>`_

Indices and tables
==================

* :ref:`genindex`
* :ref:`search`
