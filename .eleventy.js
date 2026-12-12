const yaml = require("js-yaml");

module.exports = function(eleventyConfig) {
    eleventyConfig.addDataExtension("yaml,yml", (contents) => yaml.load(contents));

    // Copy all *.css resources to proper location in target site.
    eleventyConfig.addPassthroughCopy({ "src/_assets/css": "css" });

    // Copy all image resources to proper location in target site.
    eleventyConfig.addPassthroughCopy({ "src/_assets/img": "img" });
    eleventyConfig.addPassthroughCopy({ "src/_assets/js": "js" });
    eleventyConfig.addPassthroughCopy({ "src/_assets/pdf": "pdf" });

    return {
      dir: {
        // Where your content lives
        input: "src",
        // layouts directory - relative to the dir.inpur
        layouts: "_layouts",
        // Where Eleventy will generate your website
        output: "_site",
      }
    };
  };
  