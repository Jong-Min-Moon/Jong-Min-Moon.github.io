---
layout: project
title: "Statistical Computing for Data Science II"
description: "Advanced Monte Carlo statistical methods for Bayesian data analysis and data science."
importance: 1
category: [coursework, stat, computational statistics]
content_type: coursework
type_indicator: "Coursework & Computational Method Overview"
project_handle: sta-6172
course_number: STA6172
institution: Yonsei University
course_level: Graduate
---

> [!NOTE]
> **Type Indicator:** Coursework & Computational Method Overview

## Objectives and Overview
This course introduces advanced Monte Carlo statistical methods that form standard computational toolkits in Bayesian data analysis and data science. Implementations cover C/C++, R, Python, and Julia.

## Core Topics
1. **MCMC Foundations:** Markov Chain Monte Carlo fundamentals.
2. **Advanced MCMC I:** Data Augmentation, Hit-and-Run, Multiple-Try Metropolis.
3. **Advanced MCMC II:** Reversible Jump MCMC, Adaptive Proposals, Simulated Annealing.
4. **Auxiliary Variable MCMC:** Simulated Tempering, Slice Sampling, Swendsen-Wang Algorithm.
5. **Approximate Bayesian Computation:** ABC regression, ABC with MCMC and SMC, model selection.
6. **Hamiltonian Monte Carlo:** Standard HMC, MALA, Riemann Manifold HMC, NUTS, Stochastic Gradient MCMC.
7. **Population-Based & SAMC:** Parallel Tempering, Evolutionary Monte Carlo, Equi-Energy Sampler, SAMC algorithms.

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['sta-6172'] | reverse %}

{% if category_posts.size > 0 %}
  {% assign all_tags = "" | split: "" %}
  {% for post in category_posts %}
    {% for tag in post.tags %}
      {% assign all_tags = all_tags | push: tag %}
    {% endfor %}
  {% endfor %}
  {% assign unique_tags = all_tags | uniq | sort %}

  <div class="project-filters">
      <button class="filter-btn active" data-filter="all">All</button>
      {% for tag in unique_tags %}
      <button class="filter-btn" data-filter="{{ tag }}">{{ tag }}</button>
      {% endfor %}
  </div>

  <div class="grid">
    <div class="grid-sizer"></div>
    {% for post in category_posts %}
      <div class="grid-item" data-category="{{ post.tags | jsonify | escape }}">
        {% if post.redirect -%}
        <a href="{{ post.redirect }}">
        {%- else -%}
        <a href="{{ post.url | relative_url }}">
        {%- endif %}
          <div class="card hoverable">
            <div class="card-body">
              <h2 class="card-title text-lowercase">{{ post.title }}</h2>
              <p class="card-text">{{ post.description }}</p>
              <div class="row ml-1 mr-1 p-0">
                {% for tag in post.tags %}
                  <span class="badge badge-secondary mr-1 mb-1">{{ tag }}</span>
                {% endfor %}
              </div>
            </div>
          </div>
        </a>
      </div>
    {% endfor %}
  </div>

  <script src="{{ '/assets/js/projects.js' | relative_url }}"></script>
{% else %}
  <p>No posts found for this course yet.</p>
{% endif %}
</div>
