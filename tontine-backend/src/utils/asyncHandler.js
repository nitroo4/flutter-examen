/**
 * Évite les try/catch répétés dans les controllers :
 * capture les erreurs des fonctions async et les transmet à next().
 */
export const asyncHandler = (fn) => (req, res, next) => {
  Promise.resolve(fn(req, res, next)).catch(next);
};
