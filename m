Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916132;
	b=oyYdvbkojNbGOmYCOuiL2Jlm4vVyvNJLa6zmBg71bGY3SSSmC0dltozTQifdetJ9c4T7
	 K4cBHHqZU0dnLON9JKmmjy8l77/8n/MFzC2Yer4Iesir6B0qST98lFykzOley000Ao3bc
	 QBMzWwm2LNkDGtrtWRJxwp1Sc9e2VyNpFu0eLnRmzBXDFcfZX4YV/JUhEqeFMllyQ1tLE
	 /8e76aCo+QaSBf42BcNAq7O6ox/XFlfjPZCi/7z7A5vpvH0Adqa8+ase9HazdEuw1T85X
	 HZUz105NGZIvBKEPbNe6blaEpmUv3FgoT9mdHm4DSt+OKMbAB+Yj1LxlQ2Lypqa6Fng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916132;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kmNiJx33QLkmO0kMSaHmnIX5BDDeESlx6AhU9g4Tn4s=;
	b=Ch302p3s+pbNH1LZbwOnYQymy4JOi3QrA0A1x5vytiuGhju1xGI9/xqZJZKM1OYF6Ot9
	 lytAphEVp+gb4NaicfHdnwTHX4UmBF3VO16hMvLD5suUFkuQqW2COIAKhkHR+B7PQiH2N
	 iDmRX4EGZ6qkpW0mcbhvJdbOYZAHNmFvy30VTUI2ibzheRrq+YrMgvJoHd/cWz1sa4X7f
	 FRD855cURZxVjjQyISBK3lPRs5fobAZKJgV17z1kdRmaK9CydwdPicrvmV22NVgfcZW1K
	 yoci9qi3X2BuzFF9jUrpMbFps03VdLqI3xwKvcA2kBSsXhgHqNFNoGbRSWGIK5iSVbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G2q0CkIq;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 305C9606A325;
	Thu, 10 Dec 2026 15:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 305C9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G2q0CkIq
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E1EF21476;
	Thu, 10 Dec 2026 07:22:06 -0800 (PST)
Received: from [10.57.54.4] (unknown [10.57.54.4])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 557A53F7B4;
	Thu, 10 Dec 2026 07:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796916129; bh=OtJUc1ZD968IMMWnr2T7ShC66aC2UQr7zBxSredlvYo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=G2q0CkIqWIBpoSTjLViQR0bSFKmP/QOc2p5OxnuPEG47N1g6xvLzbtLc+tcVd7Ck2
	 OKw211iOyVaZNxhO8ftL/rxk5XPJ3b6ZjFYbAjQzTBtNcUzNOCZuMd6OxXKWSA7YJq
	 tp9sI9R1Fd+wVOLJMC+l8+AE/rnoLyv3pftciXMY=
Message-ID: <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
Date: Thu, 10 Dec 2026 15:21:57 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] iommu: sva: allow SVA without PASID
To: Sven Schnelle <svens@linux.ibm.com>, Marc Zyngier <maz@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>,
 linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210144240.351272-2-svens@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-10 2:42 pm, Sven Schnelle wrote:
> From: Arnd Bergmann <arnd@arndb.de>
> 
> On devices that are tightly integrated with the CPU and use the regular
> page tables for synchronous commands, the PASID is ignored and the
> actual ASID is used in its place, on Arm CPUs this is in TTBR0_EL1.

This is unhelpfully vague - how does a device "use" pagetables for 
"commands"? What is "the PASID"? From an Arm perspective, "devices that 
are tightly integrated with the CPU and use the regular page tables..." 
immediately brings to mind features like SPE, TRBE or especially the new 
CLA thing[1] - which it sounds like this kind of is but not - that don't 
have any obvious association with SVA or PASIDs at all.

> Create a new iommu_sva_bind_device_no_iommu() interface that lets device
> drivers install an iommu_mm object in an mm for such devices.

Why? The first paragraph has just gone to pains to explain that whatever 
this is neither needs nor can even use a PASID, so why on Earth do we 
now need to do all this hackery to set up fake SVA just to allocate a 
fake PASID to then not use?

> As before, multiple SVA devices can be used by the same process as long
> as all of them are able to use the same PASID. When a device without
> an IOMMU enables SVA, the process will still allocate a PASID that can
> be used for any other devices accessed by the same process after a
> successful call to iommu_sva_bind_device().

The code appears to imply quite the opposite of that, since it 
apparently allocates the fake PASID from a range many orders of 
magnitude larger than the largest real PASID could be (in PCIe at 
least), and that's before we even consider that devices may not even 
support that much. Thus if anything it appears to have the maximum 
possible likelihood of _not_ being usable by "any other device".

Yes I'm being pedantic, but things this non-obvious really warrant being 
explained properly.

Thanks,
Robin.

[1]https://lore.kernel.org/linux-arm-kernel/20261015142552.4128028-1-ryan.roberts@arm.com/

> Signed-off-by: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
> ---
>   drivers/iommu/iommu-sva.c | 33 ++++++++++++++++++++++++++++++++-
>   drivers/iommu/iommu.c     | 21 ++++++++++++++-------
>   include/linux/iommu.h     |  8 ++++++++
>   3 files changed, 54 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iommu/iommu-sva.c b/drivers/iommu/iommu-sva.c
> index 9827cb804363..9ca2026bfc5d 100644
> --- a/drivers/iommu/iommu-sva.c
> +++ b/drivers/iommu/iommu-sva.c
> @@ -29,7 +29,7 @@ static struct iommu_mm_data *iommu_alloc_mm_data(struct mm_struct *mm, struct de
>   	iommu_mm = mm->iommu_mm;
>   	/* Is a PASID already associated with this mm? */
>   	if (iommu_mm) {
> -		if (iommu_mm->pasid >= dev->iommu->max_pasids)
> +		if (dev->iommu && iommu_mm->pasid >= dev->iommu->max_pasids)
>   			return ERR_PTR(-EOVERFLOW);
>   		return iommu_mm;
>   	}
> @@ -156,6 +156,37 @@ struct iommu_sva *iommu_sva_bind_device(struct device *dev, struct mm_struct *mm
>   }
>   EXPORT_SYMBOL_GPL(iommu_sva_bind_device);
>   
> +/**
> + * iommu_sva_bind_device_no_iommu() - Bind a process address space to a device without iommu
> + * @dev: the device
> + * @mm: the mm to bind, caller must hold a reference to mm_users
> + *
> + * Allow the use of shared virtual addressing on devices that transparently
> + * use the CPU's page table instead of an IOMMU. A global PASID is allocated
> + * in case the same process uses another device with an IOMMU later.
> + *
> + * Must be called in from a driver that owns the device, typically from
> + * ->mmap_prepare() or ->ioctl(). The iommu_mm permanently bound to the mm
> + * and does not need to be freed separately.
> + *
> + * On error, returns a negative error number, or zero on success.
> + */
> +int iommu_sva_bind_device_no_iommu(struct device *dev, struct mm_struct *mm)
> +{
> +	struct iommu_mm_data *iommu_mm;
> +
> +	if (dev->iommu_group)
> +		return -EINVAL;
> +
> +	mutex_lock(&iommu_sva_lock);
> +	/* Allocate mm->iommu_mm->pasid if necessary. */
> +	iommu_mm = iommu_alloc_mm_data(mm, dev);
> +	mutex_unlock(&iommu_sva_lock);
> +
> +	return PTR_ERR_OR_ZERO(iommu_mm);
> +}
> +EXPORT_SYMBOL_GPL(iommu_sva_bind_device_no_iommu);
> +
>   /**
>    * iommu_sva_unbind_device() - Remove a bond created with iommu_sva_bind_device
>    * @handle: the handle returned by iommu_sva_bind_device()
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fc..1470bb9c1ca8 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3827,17 +3827,24 @@ EXPORT_SYMBOL_GPL(iommu_detach_device_pasid);
>   ioasid_t iommu_alloc_global_pasid(struct device *dev)
>   {
>   	int ret;
> +	unsigned int max_pasid;
>   
> -	/* max_pasids == 0 means that the device does not support PASID */
> -	if (!dev->iommu->max_pasids)
> +	if (!dev->iommu) {
> +		/* no IOMMU but capable of enqcmd/st64bv0: pick any PASID */
> +		max_pasid = IOMMU_PASID_INVALID - 1;
> +	} else if (dev->iommu->max_pasids) {
> +		/*
> +		 * max_pasids is set up by vendor driver based on number of
> +		 * PASID bits supported but the IDA allocation is inclusive.
> +		 */
> +		max_pasid = dev->iommu->max_pasids - 1;
> +	} else {
> +		/* max_pasids == 0 means that the device does not support PASID */
>   		return IOMMU_PASID_INVALID;
> +	}
>   
> -	/*
> -	 * max_pasids is set up by vendor driver based on number of PASID bits
> -	 * supported but the IDA allocation is inclusive.
> -	 */
>   	ret = ida_alloc_range(&iommu_global_pasid_ida, IOMMU_FIRST_GLOBAL_PASID,
> -			      dev->iommu->max_pasids - 1, GFP_KERNEL);
> +			      max_pasid, GFP_KERNEL);
>   	return ret < 0 ? IOMMU_PASID_INVALID : ret;
>   }
>   EXPORT_SYMBOL_GPL(iommu_alloc_global_pasid);
> diff --git a/include/linux/iommu.h b/include/linux/iommu.h
> index ef5043752a36..131595da295f 100644
> --- a/include/linux/iommu.h
> +++ b/include/linux/iommu.h
> @@ -1663,6 +1663,8 @@ static inline u32 mm_get_enqcmd_pasid(struct mm_struct *mm)
>   void mm_pasid_drop(struct mm_struct *mm);
>   struct iommu_sva *iommu_sva_bind_device(struct device *dev,
>   					struct mm_struct *mm);
> +int iommu_sva_bind_device_no_iommu(struct device *dev,
> +				   struct mm_struct *mm);
>   void iommu_sva_unbind_device(struct iommu_sva *handle);
>   u32 iommu_sva_get_pasid(struct iommu_sva *handle);
>   void iommu_sva_invalidate_kva_range(unsigned long start, unsigned long end);
> @@ -1673,6 +1675,12 @@ iommu_sva_bind_device(struct device *dev, struct mm_struct *mm)
>   	return ERR_PTR(-ENODEV);
>   }
>   
> +static inline int iommu_sva_bind_device_no_iommu(struct device *dev,
> +				   struct mm_struct *mm)
> +{
> +	return -ENODEV;
> +}
> +
>   static inline void iommu_sva_unbind_device(struct iommu_sva *handle)
>   {
>   }

