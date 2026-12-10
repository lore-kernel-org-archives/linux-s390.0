Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923455;
	b=rc66EWWAklkeMqAB48IR2D6L9IJsaT5fPvMnYwKlCYCywlJqTrjh7BHwwR0avSNqmKze
	 iMkkICnyCuywP8gfr+zXHnJ83yA+U2A0o+3l/Y3outyM5DDIYo4rC7BhAiv73ySf/sAYp
	 JqSri9dlJIIduu+TJ3JOFx5YqwEbcp1c/xjbtpO6EPFftMtt8LTm7WsdDyFvIKvE6jsdg
	 ENUfwXPYWMyVFahbSfJMgo3cL98PNDgU/js6H6kauMCwauGKBHdxRsMZAn85c5jQH4KW8
	 thX0kQEvgaYKLAjLzfJh64HDp9vdkq3byEEFmjxrST/+K7aFRhlcUwC5f4S7iDfrAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923455;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=wKLFMfQLd6bJbwMppncaMm8FnpCr4CFAin6/7zPA1Bk=;
	b=N37rRiVpez241yJTh1lw7dYOHGFVU4tPdvZQv4qunqyjCujmSYZRFHSXmFW1Td7dxs9Y
	 zGFPR/Pa1S9904y85Yuy8y4tnEe89gP1tnsmF/KUEBoz5RHJ3Dpt1+9NrV80cUaHETVRX
	 ArvpyRMujH3/sVarzPNeaVSH/EiU9GmY7ia0r8qG9qlZO9I/vXTs0PDQ9pIvy1xe6cN/T
	 ERhkMoQ6s9GebgTjWEnhTWTAkzGZyiVTcTdRCKljzwn9NOLG3axFX0eonLHlAwJh7ZKhB
	 PH+yDt2Ct6uwyipIn7kzT7chdeV8Rt8p+Xgmbte1L9Pd/mu0YbrD63I4XoIOw8kM+SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DBDDPnPJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DD7A606A31D;
	Thu, 10 Dec 2026 17:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DD7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=DBDDPnPJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D3229143D;
	Thu, 10 Dec 2026 09:24:10 -0800 (PST)
Received: from [10.57.54.4] (unknown [10.57.54.4])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 156913F7B4;
	Thu, 10 Dec 2026 09:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796923453; bh=ukHI7g6reOhO939Yo1eFp3dJFCk1WYmSW8oZ5JQx2b8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DBDDPnPJHY5rH7P7PYJEywWmPB1lq49fcvcl3BBwlYHgIxWtxzf0a0/xR1EPUo2VX
	 HTgVc4o/B7+bwpjSlOHX6ypgp5LkGArc9plOm6Jd4r5N5KRQWciMp3rvY7klrIa6Qs
	 DzTTIox1qpRtkwEyAa3mw1ub0m9OlJLqA4DDfTUo=
Message-ID: <a875f435-ceed-47de-bfde-499e890e829f@arm.com>
Date: Thu, 10 Dec 2026 17:24:09 +0000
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
To: Arnd Bergmann <arnd@arndb.de>, Sven Schnelle <svens@linux.ibm.com>,
 Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Hendrik Brueckner <brueckner@linux.ibm.com>,
 Ulrich Weigand <Ulrich.Weigand@de.ibm.com>, linux-s390@vger.kernel.org
References: <20261210144240.351272-1-svens@linux.ibm.com>
 <20261210144240.351272-2-svens@linux.ibm.com>
 <ee186ca5-4523-40cd-ae9c-a3e414e7562e@arm.com>
 <b4bbf75a-15d4-461f-a1f5-e78717d85b29@app.fastmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <b4bbf75a-15d4-461f-a1f5-e78717d85b29@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-10 4:02 pm, Arnd Bergmann wrote:
> On Thu, Dec 10, 2026, at 16:21, Robin Murphy wrote:
>> On 2026-12-10 2:42 pm, Sven Schnelle wrote:
>>> From: Arnd Bergmann <arnd@arndb.de>
>>>
>>> On devices that are tightly integrated with the CPU and use the regular
>>> page tables for synchronous commands, the PASID is ignored and the
>>> actual ASID is used in its place, on Arm CPUs this is in TTBR0_EL1.
>>
>> This is unhelpfully vague - how does a device "use" pagetables for
>> "commands"? What is "the PASID"? From an Arm perspective, "devices that
>> are tightly integrated with the CPU and use the regular page tables..."
>> immediately brings to mind features like SPE, TRBE or especially the new
>> CLA thing[1] - which it sounds like this kind of is but not - that don't
>> have any obvious association with SVA or PASIDs at all.
> 
> The driver in patch 3 exposes an MMIO area that is accessed using
> st64bv0 to pass command descriptors into a device. The device itself
> is not connected to an SMMU and only accesses memory synchronously
> while the CPU is executing the st64bv0 instruction, so it is able to
> use the ttbr0 page tables and not need a PASID.

Right, but that sure sounds like one very specific thing, far from 
"devices" in general ;)

>>> Create a new iommu_sva_bind_device_no_iommu() interface that lets device
>>> drivers install an iommu_mm object in an mm for such devices.
>>
>> Why? The first paragraph has just gone to pains to explain that whatever
>> this is neither needs nor can even use a PASID, so why on Earth do we
>> now need to do all this hackery to set up fake SVA just to allocate a
>> fake PASID to then not use?
> 
> The idea is that st64bv0 can only safely be enabled in a process that
> has a valid PASID, because the same process can in theory use another
> device over PCIe that does use the SMMU PASID feature.

But why? Sure SVA (currently) depends on PASIDs, and it is logical that 
using ST64BV0 in conjunction with real SVA devices wants ACCDATA_EL1 to 
hold the one true PASID for the process, but what exactly is "unsafe" 
about using ST64BV0 in a process with _no_ SVA attachment, with 
ACCDATA_EL1 just set to 0, or maybe the regular ASID or whatever?

I will of course readily accept the argument that it would not be safe 
to expose ST64BV - not 0 - (which it seems that this thing could 
otherwise use) in the presence of other devices which _are_ expected to 
consume a PASID from the first word, but that's not one that anyone 
seems to have made here.

> iommu_sva_bind_device()
> ensures that all devices that successfully call it are able to share the
> same PASID.
> 
> I'll update the patch description to clarify this.
> 
> My original version (not posted in public) did this differently
> and would set "iommu_mm.pasid = IOMMU_NO_PASID" for devices without
> an IOMMU. This would be fine for the IBM accelerator case, but ended
> up being more complex to implement and artificially limits
> processes to access either PASID-based devices or this device.
> 
>>> As before, multiple SVA devices can be used by the same process as long
>>> as all of them are able to use the same PASID. When a device without
>>> an IOMMU enables SVA, the process will still allocate a PASID that can
>>> be used for any other devices accessed by the same process after a
>>> successful call to iommu_sva_bind_device().
>>
>> The code appears to imply quite the opposite of that, since it
>> apparently allocates the fake PASID from a range many orders of
>> magnitude larger than the largest real PASID could be (in PCIe at
>> least), and that's before we even consider that devices may not even
>> support that much. Thus if anything it appears to have the maximum
>> possible likelihood of _not_ being usable by "any other device".
>>
>> Yes I'm being pedantic, but things this non-obvious really warrant being
>> explained properly.
> 
> The allocation should normally get a small number that would work
> for any type of IOMMU (or none). Unless I intentionally pick
> the IOMMU_NO_PASID case, any limit would be artificial, though
> maybe limiting it to a 20 bit number would make sense since that
> is the largest that any PCI device can do.

Sure, but "should normally" is still a long way from an unequivocal 
"can" - all it takes is for someone to tweak the IDA internals if it's 
found that some other kind of allocation pattern works even better ;)

I'll also point out that "SVA without PASID" is an actual use-case of 
interest for IOMMUs (i.e. just attaching an SVA domain as the whole 
device's regular iommu_domain), so in general we don't really want to 
conflate that with a different "not-SVA without IOMMU" notion either.

Thanks,
Robin.

