using System;
using System.Collections.Generic;
using System.Linq;
using AutoMapper;

namespace Stackoverflow.ApplicationLayer.Extensions
{
    public static class MapperExtensions
    {
        private static void IgnoreUnmappedProperties(TypeMap map, IMappingExpression expr)
        {
            foreach (var propName in map.GetUnmappedPropertyNames())
            {
                expr.ForMember(propName, opt => opt.Ignore());
            }
        }

        public static void IgnoreUnmapped(this IMapperConfigurationExpression cfg)
        {
            cfg.ForAllMaps(IgnoreUnmappedProperties);
        }
    }

}
