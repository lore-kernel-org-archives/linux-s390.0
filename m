Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323015;
	b=Kvctg+RL0zo7ca/RABobdBJpi4WycPb0Eiksay9UCJ4tn5wzve/5phuooqOOukneAU09
	 nhyRwxm1Ch+LIJXUkxVykFx4RA+eo9m+DhLSHdQoa8bRFiENSoIgENo1ly9BojhrRu0Zl
	 ONA0hGXsZvef3W4jClbMzFbYbh1MVvXK2fpM8fKTMa2iShsONLAmAiTJZz0QsvgpUn2Tm
	 R3SCRmZYBq/f6fObVw8kvR3LVdCPde0R24kAx6CnelhWUOxZz61kC/tW4MTpY5PhIv9xe
	 1Tax5I7vsMzHR0d3fZ4jDE5xEIsLtZIRlX449SaJ5SIgW25qNAbdGj9XNwyCHStR5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323015;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=5H1vu1Qb3wzxCvOT99f3QS6S2S21Phj5WsMbmI9K0CA=;
	b=RXROjBMOrIx66l7DWS38Q+nP/vYX/gR0QVZMU4QlmPhBuRNl4QFtL/LnYAXlx2Z94GE/
	 U4yNyAOeFQqzC8+zsSf073ZIcjmz+98sNiy1vlTZhOiuEpJtZM88JwCj4Nm2KL7k/wVYv
	 1cYgCnvNPCoVWQgtC4E1CgO/SCrDjkFiHPzTgr4VwA1GcN/xRk/PUNMmofYOAWIuIJAGH
	 oHCGMQGAd95Bqm4JEeOv5IwS2EpjngvUMoYgS1DqG2M94roeybxInXHyBn7/c4HbXvHVK
	 abhLbN3paT1+B35SaJFMvJfT35klIFzNH3uz1PSyF0XVknBL/tVMJf27NcwH4lNVVnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LubV5cpo;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F07606A32F;
	Thu,  3 Dec 2026 18:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F07606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LubV5cpo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796323016; x=1827859016;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=5H1vu1Qb3wzxCvOT99f3QS6S2S21Phj5WsMbmI9K0CA=;
  b=LubV5cpoi9dPfHa/G68pXTL9g6T9UFcpR2FNa1yqhMDyux7V8EutpIYG
   vdJH6N+FFoqB3sSQOKM7La0qo3lQp58uaHknwOhdDVFhBnCAyvRjDLzM/
   mYiInO9S+0dk6zPuaTGoceY+BFy/ar0AByxZFzgw004jfr1ee1RfZ5iTP
   Mw+b+LqsrlvM5oUvkK307WmD7ClgTxhIoRAjFli+Ju0SK2uC/FRCCJrow
   olGoRELW49fK9cPq7XMk3cso/3PotIf2MVSeahMkhBC2hW3ArPewac8WZ
   otBfhbzQ3xxRI1U2InqrH4vkLlk+UgLH7Qbf3a8+21f7boOc+ima4lbN0
   Q==;
X-CSE-ConnectionGUID: Vd3J8YspTdymHqcRL+HEUw==
X-CSE-MsgGUID: /Vfh8gbySzqI89D4Twdt8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5214941"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5214941"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:36:54 -0800
X-CSE-ConnectionGUID: XSmogpaCTy2kGFMrB0wqfw==
X-CSE-MsgGUID: 3X0tov6AQ9+koNwmlNQnoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15641579"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 03 Dec 2026 10:36:51 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBfl-00000001iQ7-1Gev;
	Thu, 03 Dec 2026 18:36:49 +0000
Date: Fri, 4 Dec 2026 02:36:13 +0800
From: kernel test robot <lkp@intel.com>
To: Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Mike Rapoport <rppt@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-s390@vger.kernel.org
Subject: Re: [PATCH 04/17] s390/vmem: Use generic page table allocators for
 vmem page tables
Message-ID: <20261204022410.JRnLDpP1-lkp@intel.com>
References: <20261203103345.1206548-5-hca@linux.ibm.com>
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
In-Reply-To: <20261203103345.1206548-5-hca@linux.ibm.com>

Hi Heiko,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 799dd936553182df5770dde7f38d94c8337df75a]

url:    https://github.com/intel-lab-lkp/linux/commits/Heiko-Carstens/s390-boot-Initialize-asce_limit-for-init_mm-properly/20261203-113329
base:   799dd936553182df5770dde7f38d94c8337df75a
patch link:    https://lore.kernel.org/r/20261203103345.1206548-5-hca%40linux.ibm.com
patch subject: [PATCH 04/17] s390/vmem: Use generic page table allocators for vmem page tables
config: s390-allnoconfig (https://download.01.org/0day-ci/archive/20261204/20261204022410.JRnLDpP1-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204022410.JRnLDpP1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204022410.JRnLDpP1-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: vmem_pte_free+0x4a (section: .text) -> memblock_free (section: .init.text)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
