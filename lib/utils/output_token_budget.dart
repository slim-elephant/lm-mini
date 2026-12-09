/// Max Output Tokens compared with the context the model can actually use.
///
/// The prompt and the reply share one context window, so a reply limit at or
/// above that window can never be reached and usually ends in an empty or
/// failed reply.
abstract final class OutputTokenBudget {
  /// The context the model really has, in tokens, or 0 when unknown.
  ///
  /// What LM Studio has loaded wins over the setting (the setting only applies
  /// after a reload). [contextSettingApplies] is false for backends where the
  /// Context Length row is hidden. The model's own maximum caps both.
  static int effectiveContext({
    required int contextSetting,
    int loadedContext = 0,
    int modelMax = 0,
    bool contextSettingApplies = true,
  }) {
    var limit = loadedContext > 0
        ? loadedContext
        : (contextSettingApplies && contextSetting > 0 ? contextSetting : 0);
    if (modelMax > 0 && (limit == 0 || modelMax < limit)) limit = modelMax;
    return limit;
  }

  /// True when [maxTokens] leaves no room for the prompt in [context].
  static bool exceeds(int maxTokens, int context) =>
      maxTokens > 0 && context > 0 && maxTokens >= context;
}
