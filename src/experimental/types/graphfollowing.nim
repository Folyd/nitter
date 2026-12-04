# SPDX-License-Identifier: AGPL-3.0-only
# Types for the X/Twitter GraphQL "Following" response.
# The entries share the same shape as ListMembers (a user/cursor timeline),
# so we reuse `Instruction` from graphlistmembers; only the wrapper path differs
# (data.user.result.timeline.timeline.instructions).
import graphlistmembers

type
  GraphFollowing* = object
    data*: tuple[user: FollowingUser]

  FollowingUser* = object
    result*: FollowingResult

  FollowingResult* = object
    timeline*: FollowingTimelineOuter

  FollowingTimelineOuter* = object
    timeline*: FollowingTimelineInner

  FollowingTimelineInner* = object
    instructions*: seq[Instruction]
