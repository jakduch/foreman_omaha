# Releasing the plugin

To release the plugin:

1. Check out the branch you want to release from.
2. Determine the next version according to [semantic versioning](https://semver.org/).
   - Increase the major version when the minimum supported Foreman version changes.
   - Otherwise, follow the standard semantic-versioning rules.
3. Update `ForemanOmaha::VERSION` in `lib/foreman_omaha/version.rb`.
4. Commit the change with the message `Release $version`.
5. Add an annotated tag without a `v` prefix:

   ```shell
   git tag -a "$version" -m "Release $version"
   ```

   Sign the tag when possible by using `-s` instead of `-a`.
6. Push the commit and tag to the upstream repository:

   ```shell
   git push --follow-tags
   ```

Pushing the tag triggers the [release workflow](.github/workflows/release.yml), which builds the gem and publishes it to [RubyGems.org](https://rubygems.org/gems/foreman_omaha) by using trusted publishing.

After the gem is published, create a packaging PR in [foreman-packaging](https://github.com/theforeman/foreman-packaging), or trigger one with:

```shell
gh workflow run bump_packages.yml \
  --repo theforeman/foreman-packaging \
  --raw-field package=foreman_omaha
```

## Permissions

Creating and pushing the release tag requires write access to the repository.
If you do not have write access, prepare the version bump on your fork and open a pull request, then ask a maintainer to create and push the tag after merging it.

Triggering the packaging workflow and merging the resulting pull request also require the corresponding repository permissions.
