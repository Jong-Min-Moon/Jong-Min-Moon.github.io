---
layout: project
title: "Optimization for the Information and Data Sciences"
description: "Graduate level course on convex optimization, first-order algorithms, and their applications in data science."
importance: 1
category: [coursework, opt, optimization]
content_type: coursework
type_indicator: "Coursework & Curriculum Overview"
project_handle: ee-588
course_number: EE 588
institution: USC Viterbi
course_level: Graduate
---

> [!NOTE]
> **Type Indicator:** Coursework & Curriculum Overview

## Course Description
Convex sets, functions, and optimization problems. Basic convex analysis and theory of convex programming. Efficient first-order algorithms and applications in the information and data sciences.

## Course Details
- **Units:** 4
- **Prerequisite:** EE 441
- **Recommended Preparation:** EE 503
- **Instruction Mode:** Lecture, Discussion

---

# Related Posts

<div class="projects">
{% assign category_posts = site.categories['ee-588'] | reverse %}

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
