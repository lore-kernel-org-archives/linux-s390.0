Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367394;
	b=C+nerXUOXyyH/WHbisV5cl94FPWGrjbM8of/cb9EA2KYC0wqVs/+bbnvfaYrzQvyFt9q
	 0lB+F6NzD+0O6Iuo9jzpkr1v6mC0ywzrVJnWJjQhdnt46mG5HGlew1sBt+mqt88PLYGEo
	 VkUkNPXQ/Ru1BBQBR26GTQ9IK5mvYInTApGezOyEQpX6cenCddep37A6hY5gSojgUNaDr
	 aXx+8/Ctb6UJfjINqdsdQHI50BBPRwBWCHHfLFz7M7LWm5vs3hf/4t1SeL9Q8BtFBz6s0
	 r1B4gaRMMk2xhBi7RhcGV6nMUEIQ730d8/stK/wfwtdDvWNsA4bvU8YkcTjU8N97piw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367394;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=DRuBNLS5OSdnt5nnyfShlJlwBGjeK0aXC+MRaRPo4/U=;
	b=sYjLBGbRgDRL3LffqxWy5n8X0M+YxeAQbn6pYQAL6umsLJHfoX8cnGBE3joVRUyT8/aJ
	 szS4E9ze9chow7tSPSU+U8k244sHZLweCCFii7k4ISOUo7QNXL3u7fAUVYVm6saEHWKdj
	 Lw5gPiOf+5iwpjetFHSgYy9yMhZEX2giCp/ekTGKbzvMTNWN8ydcqzDA5G4bXErFXxE2y
	 gavlvSNcUwamuf3T6IufOz8p9uxDdECvH1806QGG9ejPkU7Ni2zG8QTRa18piOsDy+toH
	 yvowtjX8QOuzI3aHxF8uYiEYMo7oUYwp6NyNuk3S76poisZH6vLm46ZujaefVtYIQ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="h2/dMDl8";
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A20FE606A31F;
	Tue, 15 Dec 2026 20:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A20FE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h2/dMDl8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797367393; x=1828903393;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=DRuBNLS5OSdnt5nnyfShlJlwBGjeK0aXC+MRaRPo4/U=;
  b=h2/dMDl8s8yBJjHCIGg8MZ5mb8W9gV/SjsNsWfvd2mgx7CjAY3uPQfgE
   xSXUj9P2JK1UQBNv3LN9FoWuM9s/0DExHo/aEJgm55piLwVL7GwJ6DDhW
   tuOC/QKPLfjcnw4nKMsYXeGS1v3z3MCJANoK41Do409gabFyTuCYdTWXR
   SrLwMP5ACKRxI5Bd1OOvY1dbWVnPcfmyotoLFrHyQW1NWIV3IEQ/EUFBC
   28ANhCedyJTDI4xB1TXM1WiJqeXWRjMK5Tb8LbTKqFVsdwdACx4vlTxb8
   8pG1ZNmRsLqsjEpF1+s5NOlGu0H8joOm8PThLHIVtw8xhZzoOkF0aLPXa
   A==;
X-CSE-ConnectionGUID: 1DTumFQPRA60+jDWjU8l1g==
X-CSE-MsgGUID: guKkrFNJQMuKlU+xOLFEZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6440786"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6440786"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 12:43:12 -0800
X-CSE-ConnectionGUID: o4fn7uJuSyKH5KSZxX6XuA==
X-CSE-MsgGUID: crOlikFuRLe59y0BPjhqyQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17068800"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 12:43:08 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdZMX-00000000Jmd-0mWn;
	Tue, 15 Dec 2026 20:43:05 +0000
Date: Wed, 16 Dec 2026 04:43:00 +0800
From: kernel test robot <lkp@intel.com>
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Robin Murphy <robin.murphy@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>, linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Hendrik Brueckner <brueckner@linux.ibm.com>,
	Ulrich Weigand <Ulrich.Weigand@de.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>, linux-s390@vger.kernel.org,
	Sven Schnelle <svens@linux.ibm.com>
Subject: Re: [PATCH v3 3/3] firmware: ibm-sfa: add ARM on s390 accelerator
 driver
Message-ID: <20261216042717.MybccWfw-lkp@intel.com>
References: <20261214204250.1165227-4-svens@linux.ibm.com>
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
In-Reply-To: <20261214204250.1165227-4-svens@linux.ibm.com>

Hi Sven,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700]

url:    https://github.com/intel-lab-lkp/linux/commits/Sven-Schnelle/iommu-sva-allow-SVA-without-PASID/20261214-214244
base:   https://github.com/intel-lab-lkp/linux Arnd-Bergmann/arm64-kvm-save-and-restore-ACCDATA_EL1-if-used-by-host/20261203-105700
patch link:    https://lore.kernel.org/r/20261214204250.1165227-4-svens%40linux.ibm.com
patch subject: [PATCH v3 3/3] firmware: ibm-sfa: add ARM on s390 accelerator driver
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261216/20261216042717.MybccWfw-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216042717.MybccWfw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216042717.MybccWfw-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/iommu/iommu-sva.c:5:
   In file included from include/linux/mmu_context.h:5:
   In file included from arch/hexagon/include/asm/mmu_context.h:15:
   In file included from arch/hexagon/include/asm/pgalloc.h:14:
>> include/asm-generic/pgalloc.h:21:26: error: call to undeclared function 'pagetable_alloc_noprof'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      21 |         struct ptdesc *ptdesc = pagetable_alloc_noprof(GFP_PGTABLE_KERNEL, 0);
         |                                 ^
>> include/asm-generic/pgalloc.h:21:17: error: incompatible integer to pointer conversion initializing 'struct ptdesc *' with an expression of type 'int' [-Wint-conversion]
      21 |         struct ptdesc *ptdesc = pagetable_alloc_noprof(GFP_PGTABLE_KERNEL, 0);
         |                        ^        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> include/asm-generic/pgalloc.h:25:7: error: call to undeclared function 'pagetable_pte_ctor'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      25 |         if (!pagetable_pte_ctor(mm, ptdesc)) {
         |              ^
>> include/asm-generic/pgalloc.h:26:3: error: call to undeclared function 'pagetable_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      26 |                 pagetable_free(ptdesc);
         |                 ^
>> include/asm-generic/pgalloc.h:30:2: error: call to undeclared function 'ptdesc_set_kernel'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      30 |         ptdesc_set_kernel(ptdesc);
         |         ^
>> include/asm-generic/pgalloc.h:32:9: error: call to undeclared function 'ptdesc_address'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      32 |         return ptdesc_address(ptdesc);
         |                ^
   include/asm-generic/pgalloc.h:32:9: error: incompatible integer to pointer conversion returning 'int' from a function with result type 'pte_t *' [-Wint-conversion]
      32 |         return ptdesc_address(ptdesc);
         |                ^~~~~~~~~~~~~~~~~~~~~~
   include/asm-generic/pgalloc.h:57:2: error: call to undeclared function 'pagetable_dtor_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      57 |         pagetable_dtor_free(virt_to_ptdesc(pte));
         |         ^
>> include/asm-generic/pgalloc.h:57:22: error: call to undeclared function 'virt_to_ptdesc'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      57 |         pagetable_dtor_free(virt_to_ptdesc(pte));
         |                             ^
   include/asm-generic/pgalloc.h:57:22: note: did you mean 'irq_to_desc'?
   include/linux/irqnr.h:10:25: note: 'irq_to_desc' declared here
      10 | extern struct irq_desc *irq_to_desc(unsigned int irq);
         |                         ^
   In file included from drivers/iommu/iommu-sva.c:5:
   In file included from include/linux/mmu_context.h:5:
   In file included from arch/hexagon/include/asm/mmu_context.h:15:
   In file included from arch/hexagon/include/asm/pgalloc.h:14:
   include/asm-generic/pgalloc.h:76:11: error: call to undeclared function 'pagetable_alloc_noprof'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      76 |         ptdesc = pagetable_alloc_noprof(gfp, 0);
         |                  ^
>> include/asm-generic/pgalloc.h:76:9: error: incompatible integer to pointer conversion assigning to 'struct ptdesc *' from 'int' [-Wint-conversion]
      76 |         ptdesc = pagetable_alloc_noprof(gfp, 0);
         |                ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/asm-generic/pgalloc.h:79:7: error: call to undeclared function 'pagetable_pte_ctor'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      79 |         if (!pagetable_pte_ctor(mm, ptdesc)) {
         |              ^
   include/asm-generic/pgalloc.h:80:3: error: call to undeclared function 'pagetable_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
      80 |                 pagetable_free(ptdesc);
         |                 ^
   include/asm-generic/pgalloc.h:118:2: error: call to undeclared function 'pagetable_dtor_free'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     118 |         pagetable_dtor_free(ptdesc);
         |         ^
   include/asm-generic/pgalloc.h:285:11: error: call to undeclared function 'pagetable_alloc_noprof'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     285 |         ptdesc = pagetable_alloc_noprof(gfp, order);
         |                  ^
   include/asm-generic/pgalloc.h:285:9: error: incompatible integer to pointer conversion assigning to 'struct ptdesc *' from 'int' [-Wint-conversion]
     285 |         ptdesc = pagetable_alloc_noprof(gfp, order);
         |                ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> include/asm-generic/pgalloc.h:289:2: error: call to undeclared function 'pagetable_pgd_ctor'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     289 |         pagetable_pgd_ctor(ptdesc);
         |         ^
   include/asm-generic/pgalloc.h:292:3: error: call to undeclared function 'ptdesc_set_kernel'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     292 |                 ptdesc_set_kernel(ptdesc);
         |                 ^
   include/asm-generic/pgalloc.h:294:9: error: call to undeclared function 'ptdesc_address'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     294 |         return ptdesc_address(ptdesc);
         |                ^
   fatal error: too many errors emitted, stopping now [-ferror-limit=]
   20 errors generated.


vim +/pagetable_alloc_noprof +21 include/asm-generic/pgalloc.h

5fba4af4456b5d3 Mike Rapoport         2019-07-11   9  
5fba4af4456b5d3 Mike Rapoport         2019-07-11  10  /**
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  11)  * __pte_alloc_one_kernel - allocate memory for a PTE-level kernel page table
5fba4af4456b5d3 Mike Rapoport         2019-07-11  12   * @mm: the mm_struct of the current context
5fba4af4456b5d3 Mike Rapoport         2019-07-11  13   *
5fba4af4456b5d3 Mike Rapoport         2019-07-11  14   * This function is intended for architectures that need
5fba4af4456b5d3 Mike Rapoport         2019-07-11  15   * anything beyond simple page allocation.
5fba4af4456b5d3 Mike Rapoport         2019-07-11  16   *
5fba4af4456b5d3 Mike Rapoport         2019-07-11  17   * Return: pointer to the allocated memory or %NULL on error
5fba4af4456b5d3 Mike Rapoport         2019-07-11  18   */
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  19  static inline pte_t *__pte_alloc_one_kernel_noprof(struct mm_struct *mm)
5fba4af4456b5d3 Mike Rapoport         2019-07-11  20  {
05be0287955970b Huacai Chen           2025-11-07 @21  	struct ptdesc *ptdesc = pagetable_alloc_noprof(GFP_PGTABLE_KERNEL, 0);
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  22) 
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  23) 	if (!ptdesc)
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  24) 		return NULL;
49f5996664201a3 Kevin Brodsky         2025-04-08 @25  	if (!pagetable_pte_ctor(mm, ptdesc)) {
49f5996664201a3 Kevin Brodsky         2025-04-08 @26  		pagetable_free(ptdesc);
49f5996664201a3 Kevin Brodsky         2025-04-08  27  		return NULL;
49f5996664201a3 Kevin Brodsky         2025-04-08  28  	}
49f5996664201a3 Kevin Brodsky         2025-04-08  29  
977870522af3435 Dave Hansen           2025-10-22 @30  	ptdesc_set_kernel(ptdesc);
977870522af3435 Dave Hansen           2025-10-22  31  
c787ae5b391496f Vishal Moola (Oracle  2023-08-07 @32) 	return ptdesc_address(ptdesc);
5fba4af4456b5d3 Mike Rapoport         2019-07-11  33  }
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  34  #define __pte_alloc_one_kernel(...)	alloc_hooks(__pte_alloc_one_kernel_noprof(__VA_ARGS__))
5fba4af4456b5d3 Mike Rapoport         2019-07-11  35  
5fba4af4456b5d3 Mike Rapoport         2019-07-11  36  #ifndef __HAVE_ARCH_PTE_ALLOC_ONE_KERNEL
5fba4af4456b5d3 Mike Rapoport         2019-07-11  37  /**
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  38)  * pte_alloc_one_kernel - allocate memory for a PTE-level kernel page table
5fba4af4456b5d3 Mike Rapoport         2019-07-11  39   * @mm: the mm_struct of the current context
5fba4af4456b5d3 Mike Rapoport         2019-07-11  40   *
5fba4af4456b5d3 Mike Rapoport         2019-07-11  41   * Return: pointer to the allocated memory or %NULL on error
5fba4af4456b5d3 Mike Rapoport         2019-07-11  42   */
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  43  static inline pte_t *pte_alloc_one_kernel_noprof(struct mm_struct *mm)
5fba4af4456b5d3 Mike Rapoport         2019-07-11  44  {
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  45  	return __pte_alloc_one_kernel_noprof(mm);
5fba4af4456b5d3 Mike Rapoport         2019-07-11  46  }
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  47  #define pte_alloc_one_kernel(...)	alloc_hooks(pte_alloc_one_kernel_noprof(__VA_ARGS__))
5fba4af4456b5d3 Mike Rapoport         2019-07-11  48  #endif
5fba4af4456b5d3 Mike Rapoport         2019-07-11  49  
5fba4af4456b5d3 Mike Rapoport         2019-07-11  50  /**
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  51)  * pte_free_kernel - free PTE-level kernel page table memory
5fba4af4456b5d3 Mike Rapoport         2019-07-11  52   * @mm: the mm_struct of the current context
5fba4af4456b5d3 Mike Rapoport         2019-07-11  53   * @pte: pointer to the memory containing the page table
5fba4af4456b5d3 Mike Rapoport         2019-07-11  54   */
5fba4af4456b5d3 Mike Rapoport         2019-07-11  55  static inline void pte_free_kernel(struct mm_struct *mm, pte_t *pte)
5fba4af4456b5d3 Mike Rapoport         2019-07-11  56  {
49f5996664201a3 Kevin Brodsky         2025-04-08 @57  	pagetable_dtor_free(virt_to_ptdesc(pte));
5fba4af4456b5d3 Mike Rapoport         2019-07-11  58  }
5fba4af4456b5d3 Mike Rapoport         2019-07-11  59  
5fba4af4456b5d3 Mike Rapoport         2019-07-11  60  /**
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  61)  * __pte_alloc_one - allocate memory for a PTE-level user page table
5fba4af4456b5d3 Mike Rapoport         2019-07-11  62   * @mm: the mm_struct of the current context
5fba4af4456b5d3 Mike Rapoport         2019-07-11  63   * @gfp: GFP flags to use for the allocation
5fba4af4456b5d3 Mike Rapoport         2019-07-11  64   *
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  65)  * Allocate memory for a page table and ptdesc and runs pagetable_pte_ctor().
5fba4af4456b5d3 Mike Rapoport         2019-07-11  66   *
5fba4af4456b5d3 Mike Rapoport         2019-07-11  67   * This function is intended for architectures that need
5fba4af4456b5d3 Mike Rapoport         2019-07-11  68   * anything beyond simple page allocation or must have custom GFP flags.
5fba4af4456b5d3 Mike Rapoport         2019-07-11  69   *
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  70)  * Return: `struct page` referencing the ptdesc or %NULL on error
5fba4af4456b5d3 Mike Rapoport         2019-07-11  71   */
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  72  static inline pgtable_t __pte_alloc_one_noprof(struct mm_struct *mm, gfp_t gfp)
5fba4af4456b5d3 Mike Rapoport         2019-07-11  73  {
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  74) 	struct ptdesc *ptdesc;
5fba4af4456b5d3 Mike Rapoport         2019-07-11  75  
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14 @76  	ptdesc = pagetable_alloc_noprof(gfp, 0);
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  77) 	if (!ptdesc)
5fba4af4456b5d3 Mike Rapoport         2019-07-11  78  		return NULL;
d82d3bf4115217b Kevin Brodsky         2025-04-08  79  	if (!pagetable_pte_ctor(mm, ptdesc)) {
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  80) 		pagetable_free(ptdesc);
5fba4af4456b5d3 Mike Rapoport         2019-07-11  81  		return NULL;
5fba4af4456b5d3 Mike Rapoport         2019-07-11  82  	}
5fba4af4456b5d3 Mike Rapoport         2019-07-11  83  
c787ae5b391496f Vishal Moola (Oracle  2023-08-07  84) 	return ptdesc_page(ptdesc);
5fba4af4456b5d3 Mike Rapoport         2019-07-11  85  }
2c321f3f70bc284 Suren Baghdasaryan    2024-04-14  86  #define __pte_alloc_one(...)	alloc_hooks(__pte_alloc_one_noprof(__VA_ARGS__))
5fba4af4456b5d3 Mike Rapoport         2019-07-11  87  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
