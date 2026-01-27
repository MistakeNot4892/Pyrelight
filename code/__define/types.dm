#define TYPE_IS_ABSTRACT(D)     (D::abstract_type == D)
#define INSTANCE_IS_ABSTRACT(D) (D.abstract_type == D.type)
#define SUBTYPESOF(T)           (typesof(T)-T)
