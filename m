Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394051;
	b=ukB9QgcT36sNBjWT9HT7F822rsjpieyb7m4idOqKFqf9Ogm9OXMgWbcnjGXubflYY7Kj
	 AztsKjX9oi/pDnX14Wu5Dztia3nVoBBt2gsJlxFuS+4eFRnQ6s417nyA3KXuB3RK4k4q1
	 Kr1A/gD8Je7+BFvx/V+RVRuLvN3zMASH35+WrNwGmKc//bM7tgGNoyznaYg23Zfk0n6kT
	 rbfNkQPyKAmSBCL9ug9vSpQbq3q1+qwQFfiTp4FgRuzLf1ipjej2B8cem539MVaI28e0R
	 ahylbZqXjxY5AE1bXxEDka/xfR6tFAw1D01Iz8t384GxBs5gX57pwTNlXKK7Im4yymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394051;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=H9fofGxXSPrVGzYkZVEgKRmeGaPXJUSQc9AGARTUXBg=;
	b=0t3QjVfBJc8BclEMdgVGS/A7gXSPPSge9MLYf+OXWlE6f0HVotggCgOf5kmuow8foywK
	 ONFsQ0hieuwkV4sj6aKcBjyH/C9/kj6m5LGwVJ1EsVxSeEFxd3M6TIxf726ay4iEousWe
	 l3d+xkTJb/sQh7+1ADZgjMBGGe3H+ZP0W6ViDAwetejp9eHR/p3Tu6H7zkfVqyLtN5r4l
	 m2fn+Rfm/Ka8lPtYupfosI+uwRW5Imn4yJIeEdSvGsRB8oihiYrwE8wxTSGKmhXQ1m6yx
	 c8qUPC7y6HCnRvl0r8JJilt0t9Xm63AJm6GFFyEnFhJK/+PY6ekG3nOMDhAdqwejUqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JiwLXfZ+;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D74606A33C
	for <linux-s390@vger.kernel.org>; Wed, 16 Dec 2026 04:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D74606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JiwLXfZ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797394051; x=1828930051;
  h=date:from:to:cc:subject:message-id;
  bh=e7P6IUaiMuhqGJwtzXHflJ8YujyNXGZgriFfZ4gt4FM=;
  b=JiwLXfZ+pnz3JGX6Nsl7eEQzaCt5nKwPec35Gfg/jxjAGAiAADKXTDZY
   +aZ2zeBR7NzDE5NmjXpA9/gJbPs8QfK7/5SPogCFNzzMRS2YSLloXzzWL
   buj4QrTlmj/Kelvo80Pe6M6zW+5RyLZjvEKWrj4GrOXnmtos+s0Pdde/I
   G/kI7L9o89Xgl91LPr9xHoeJG892HbxQK1vdsyoqqdq5QkrkiSbId62j8
   gMyroWTgi11uhmyi2XLzXB439Yr6eDJUygO2cILA7tYOmQMNhmHC+ptTB
   V0jFsReD2BU5BRnp1oZ2wGsYaocrC83CAEWelFLjL67zDeKJYbUIlinxA
   g==;
X-CSE-ConnectionGUID: ujgFNXTATR+KtRfghPiH6g==
X-CSE-MsgGUID: yBi5JIF3QZuLh01W5Vo7hQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="697030"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="697030"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:07:30 -0800
X-CSE-ConnectionGUID: UngMAfIaRgetjfP70+JFcw==
X-CSE-MsgGUID: A1cqAMJdTDGgWo1tcDKFIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17327323"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 15 Dec 2026 20:07:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdgIY-000000003WL-1Xwn;
	Wed, 16 Dec 2026 04:07:26 +0000
Date: Wed, 16 Dec 2026 05:06:33 +0100
From: kernel test robot <lkp@intel.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-s390@vger.kernel.org,
 Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [s390:for-next 92/115] arch/s390/mm/pageattr.c:125
 is_direct_map_addr() warn: always true condition '(addr >= 0) => (0-u64max >=
 0)'
Message-ID: <20261216050534.tZSZo9mY-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git for-next
head:   95938ba3470dac0bc51783668fb1e9cff9f5e31d
commit: d20bc5ed308e1a918a322f969b9c54ce2030d59e [92/115] s390/pageattr: Only account direct mapping in direct map page counters
config: s390-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216050534.tZSZo9mY-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216050534.tZSZo9mY-lkp@intel.com/

New smatch warnings:
arch/s390/mm/pageattr.c:125 is_direct_map_addr() warn: always true condition '(addr >= 0) => (0-u64max >= 0)'

Old smatch warnings:
arch/s390/mm/pageattr.c:83 is_identity_range() warn: always true condition '(addr >= 0) => (0-u64max >= 0)'

vim +125 arch/s390/mm/pageattr.c

   122	
   123	static bool is_direct_map_addr(unsigned long addr)
   124	{
 > 125		return addr >= __identity_base && addr - __identity_base < max_mappable;
   126	}
   127	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
