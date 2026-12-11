using System;
using System.Data.Entity;
using System.Linq;
using System.Security.Cryptography;
using System.Text;

namespace UP02.Materials
{
    /// <summary>Открывает контекст EF6 для базы магазина и проверяет учётные данные.</summary>
    internal static class Core
    {
        internal const int ClientRole = 2;
        internal const int ManagerRole = 3;
        internal const int AdministratorRole = 4;

        /// <summary>Создаёт контекст на время одной операции с базой.</summary>
        /// <returns>Контекст модели Database First.</returns>
        internal static MaterialsContext Open()
        {
            var context = new MaterialsContext();
            context.Configuration.LazyLoadingEnabled = false;
            context.Configuration.ProxyCreationEnabled = false;
            return context;
        }

        /// <summary>Ищет пользователя по логину и сверяет хеш пароля.</summary>
        /// <param name="login">Логин пользователя.</param>
        /// <param name="password">Введённый пароль.</param>
        /// <returns>Пользователь при успешной проверке, иначе null.</returns>
        internal static User Authenticate(string login, string password)
        {
            using (var context = Open())
            using (var sha = SHA256.Create())
            {
                var user = context.User.AsNoTracking().Include(item => item.Role)
                    .SingleOrDefault(item => item.Login == login);
                var digest = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                var hash = BitConverter.ToString(digest).Replace("-", "").ToLowerInvariant();
                return user != null && user.RoleID >= ClientRole && user.RoleID <= AdministratorRole
                    && string.Equals(user.Password, hash, StringComparison.Ordinal) ? user : null;
            }
        }
    }
}
