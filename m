Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972873;
	b=K50BmpWldVItlbh7M8Uf7B8FdM1rmIz4RWTJgCbrHrOdG4C0oi8opyeg9fE4liHaASPn
	 EaX7M+kQKV2wcziCkZ+FWrdsHXN5SsAu7M7MENn9ZWvmYNeNYrYMw/LgMV/AkfzZQ3FfZ
	 YDidpRvqR99mC9+2tjFLWXnUrFECiYJqXN6lt17hhwyWw6/XFsancjgZD+BhPJwTb+INx
	 pnn6jzvu9sRwNCgoZDOX39BDXLDW+v1Aq+TmrbGKZWIX0LXnAmSmsN2b1IkrK8pjq689R
	 Qzi4lh/gqfZRZ5i51uCdbFVVz5PUkTAiIsQtZu4dOTEDfJc6stO9BFabHYi9+2RNzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972873;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HOug1KxMe3yjsNPHfWqynYY4MTHd6k9sbjufGOxfd+c=;
	b=TPOebsleiQRoD1xnuG4ctUx4YSdc+IzGyvuhOr2fOzgDn/nVZuIZoYiuxbR7w7TyLTWx
	 CDZc1ITF6TuAG5n1kZQ+wDq8PXDzVT7YLvLS/YMB7dKH5caCCI9pE5bRH9pDuXdhBl0YD
	 NTSUhALBTb2Tpgb26IiOeIvFTbiWyi70J7wWQURQo+0AjCu3uEe0F6n7t38M53CvmPPdc
	 z4ewp0VzZXAH/jvUpHbUBFvmkdSJ4KVRCibasXSMghugcvvmP1GtHuHGAkV9CmH4rg1m0
	 VFVcFOXV8PCcSSs8J0l3MYc3Ti8hD6Bd2QyNHbfARvTkWM18f4SIxHoUQSQTq6rqxFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPaM8zLE;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA3A606A31A;
	Fri, 11 Dec 2026 07:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RPaM8zLE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796972872; x=1828508872;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HOug1KxMe3yjsNPHfWqynYY4MTHd6k9sbjufGOxfd+c=;
  b=RPaM8zLEvkvoS1Md/sZSliritgTLwwDNLptHs+IRoKJtkezcP1kX6DJL
   MILfvirHChT76tlai9hJomtfVw4KID4jduIwFBhSt0cpM521YJnTjW7tK
   8PwgfafZr/ykfO7x/KKivvfBQjKIrDgDJPVm0Jal123M4jvSMjzRIcGgi
   hmJsUJsH8ee/0CckHjleIuaSxfxW2HVYPUhY+sAbCVJ3Bud7aN0xofquE
   1RwlhI+Dfw0Sty366ZoRyH/jmxQxtqxNQSbjlraH0RXjPfInk8R0orAea
   e60TeWpIrBk31H5i/QUqpxzxaiqAm2At6aPREz17f8e2airfz+uFP0YJu
   Q==;
X-CSE-ConnectionGUID: f1n9iT/9TsCV/c9G7AONOQ==
X-CSE-MsgGUID: k8I3TmxRREqqUZ5KN/uxzg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5967916"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5967916"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 23:07:51 -0800
X-CSE-ConnectionGUID: Z0cE4RjdS1eLu6VcbGnlPQ==
X-CSE-MsgGUID: vt1HxE4GQTCFA+0Vg+PD1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15678474"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa004.fm.intel.com with ESMTP; 10 Dec 2026 23:07:47 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbujI-000000008gJ-0ny4;
	Fri, 11 Dec 2026 07:07:44 +0000
Date: Fri, 11 Dec 2026 15:07:23 +0800
From: kernel test robot <lkp@intel.com>
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org
Subject: Re: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator
 driver
Message-ID: <20261211145945.UMqILlEU-lkp@intel.com>
References: <20261210144240.351272-4-svens@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210144240.351272-4-svens@linux.ibm.com>

Hi Sven,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700]

url:    https://github.com/intel-lab-lkp/linux/commits/Sven-Schnelle/iommu-sva-allow-SVA-without-PASID/20261210-154235
base:   https://github.com/intel-lab-lkp/linux Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700
patch link:    https://lore.kernel.org/r/20261210144240.351272-4-svens%40linux.ibm.com
patch subject: [PATCH v2 3/3] drivers: firmware: add ARM on s390 accelerator driver
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261211/20261211145945.UMqILlEU-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211145945.UMqILlEU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261211145945.UMqILlEU-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from arch/m68k/include/asm/mmu_context.h:5,
                    from include/linux/mmu_context.h:5,
                    from drivers/iommu/iommu-sva.c:5:
>> include/asm-generic/mm_hooks.h:10:40: warning: 'struct mm_struct' declared inside parameter list will not be visible outside of this definition or declaration
      10 | static inline int arch_dup_mmap(struct mm_struct *oldmm,
         |                                        ^~~~~~~~~
   include/asm-generic/mm_hooks.h:16:42: warning: 'struct mm_struct' declared inside parameter list will not be visible outside of this definition or declaration
      16 | static inline void arch_exit_mmap(struct mm_struct *mm)
         |                                          ^~~~~~~~~
>> include/asm-generic/mm_hooks.h:20:15: error: unknown type name 'bool'
      20 | static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,
         |               ^~~~
   include/asm-generic/mm_hooks.h:1:1: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
     +++ |+#include <stdbool.h>
       1 | /* SPDX-License-Identifier: GPL-2.0 */
   include/asm-generic/mm_hooks.h:21:17: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                 ^~~~
   include/asm-generic/mm_hooks.h:21:17: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
   include/asm-generic/mm_hooks.h:21:29: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                             ^~~~
   include/asm-generic/mm_hooks.h:21:29: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'
   include/asm-generic/mm_hooks.h:21:43: error: unknown type name 'bool'
      21 |                 bool write, bool execute, bool foreign)
         |                                           ^~~~
   include/asm-generic/mm_hooks.h:21:43: note: 'bool' is defined in header '<stdbool.h>'; this is probably fixable by adding '#include <stdbool.h>'


vim +/bool +20 include/asm-generic/mm_hooks.h

d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02   9  
c10e83f598d0804 Thomas Gleixner     2017-12-14 @10  static inline int arch_dup_mmap(struct mm_struct *oldmm,
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  11  				struct mm_struct *mm)
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  12  {
c10e83f598d0804 Thomas Gleixner     2017-12-14  13  	return 0;
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  14  }
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  15  
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  16  static inline void arch_exit_mmap(struct mm_struct *mm)
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  17  {
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  18  }
d6dd61c831226f9 Jeremy Fitzhardinge 2007-05-02  19  
1b2ee1266ea6477 Dave Hansen         2016-02-12 @20  static inline bool arch_vma_access_permitted(struct vm_area_struct *vma,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
