Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783363;
	b=t2z0Zc2tOw+PQqGoq33jWZIfZbHDVmyvVHVmz5RzJ/GYZJnPagMjC7SDIo0Lg27mvdlu
	 aVivpHurAYACDOlubedRQFN2iyZcz3GtOSILR7S+WjKp8yOomYvJ/NWJnUZ57zQ2u83aR
	 Wt+xTlAwJjoQtrR1ig4/yL+68k8IJrMcsvOGOBXc24XUgJzwKbupnx3KJIh4bvHcUtOS3
	 zq5DFfj4OEAO41ps8UPIkKMhcmP3rNAdX4Em14AobDM3wrTyoDUv8JeU3obhc5DtCm6gX
	 3aAltEqjExqhyYJilh8ZWsEPv9gj+eoZbr+yN9mSnLt0rgKj4c4s4N3OkS9es9NjqHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783363;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=ZjVjtKJvYqJ37YSGkXA6/FDRmfeD1p52YePldTTs5ew=;
	b=yaIfbBIca6P89z/57QBmoojG77ka7t4NdRCtAuBbCxeOPJg9fxloUpJvsiq9ovJzvD3Y
	 kWCVUJfOAHJAVzBhcYy3nwZpzCdsZXKBSAsnGgM8QptHnQ8z01qewuMttOOvV1D3f+TE1
	 1uVcE2D6BEBBupluMMQk10XIqF2Imxb64glz+UQ1ipVwgSEdpK40Qfa4MqhgJl+TO/SBa
	 XaMAKddn1m92DFQXNBG5tqvUTlOlbuWe33TzhyvoDKn50Z1R6xr1fk+BCESebm9Ufew2P
	 mCucnHM3G0RmY7nXQB35FhSo37mTp1Epul0zQSEntMMC0TTYM4Vh1G6dogQ81FUad1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mx24D9fY;
	arc=none smtp.remote-ip=91.218.175.24
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1490606A320
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 02:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1490606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mx24D9fY
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gwvdT4/9/rMhRjRoAO2qTRIwd1lMMeQwZxvdAcD9wSc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796783360; v=1; x=1797388160;
 b=mx24D9fY+yt9ztphqwVLQ1G0sX0NkPPmL11dhxb0EAGJ9dEaVbAkKWYLWoHc4e2NDKgVoN2O
 iadJZs4st3GGBZx+uTLHrQRfAjfic74phd1P/wOY11dEqNaux3qaGwS1EgmQ0rojFIQoWCP/xyN
 ueUg1/poygsRcZm7yY0EuLyY=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ea39f9c6386df981;
	Wed, 09 Dec 2026 02:29:20 +0000
X-Mizu-Trace-ID: ea39f9c6386df981
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 1/3] mm/hugetlb_vmemmap: add arch hooks for live kernel
 page table replacements
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <sashiko-outbox-257883@kernel.org>
Date: Wed, 9 Dec 2026 10:29:05 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Heiko Carstens <hca@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Oscar Salvador <osalvador@suse.de>,
 David Hildenbrand <david@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Luiz Capitulino <luizcap@redhat.com>,
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <A6551D6C-E468-4B32-9E43-615CD0F4C336@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261208133219.1559914-2-hca@linux.ibm.com>
 <sashiko-outbox-257883@kernel.org>
To: sashiko-reviews@lists.linux.dev
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 9, 2026, at 10:27, sashiko-bot@kernel.org wrote:
>=20
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] mm: document locking context for arch_vmemmap_replace_pte() =
and
>  _pmd()
> --
>=20
> commit 516ebddcf0ca81b19e74d12159882e4a56d09676
> Author: Heiko Carstens <hca@linux.ibm.com>
>=20
> mm/hugetlb_vmemmap: add arch hooks for live kernel page table =
replacements
>=20
> This commit introduces overridable arch_vmemmap_replace_pmd() and
> arch_vmemmap_replace_pte() macros in include/linux/pgtable.h and =
switches
> HVO PMD splitting and PTE remapping/restoring to use them.
>=20
>> diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
>> index 66d369870a740..654486210ad6c 100644
>> --- a/include/linux/pgtable.h
>> +++ b/include/linux/pgtable.h
>> @@ -458,6 +458,22 @@ static inline void set_ptes(struct mm_struct =
*mm, unsigned long addr,
>> #endif
>> #define set_pte_at(mm, addr, ptep, pte) set_ptes(mm, addr, ptep, pte, =
1)
>>=20
>> +/*
>> + * arch_vmemmap_replace_pte() and arch_vmemmap_replace_pmd() are =
called by
>> + * HugeTLB Vmemmap Optimization (HVO) to replace live kernel page =
table entries.
>> + *
>> + * Architectures that do not permit direct valid-to-valid page table =
entry
>> + * transitions (e.g. s390) must override these macros to perform the
>> + * replacement correctly.
>> + */
>> +#ifndef arch_vmemmap_replace_pte
>> +#define arch_vmemmap_replace_pte(mm, addr, ptep, pte) set_pte_at(mm, =
addr, ptep, pte)
>> +#endif
>> +
>> +#ifndef arch_vmemmap_replace_pmd
>> +#define arch_vmemmap_replace_pmd(mm, addr, pmdp, ptep) =
pmd_populate_kernel(mm, pmdp, ptep)
>> +#endif
>=20
> [Severity: Low]
> Should this comment document the locking and execution contexts for
> arch_vmemmap_replace_pmd() and arch_vmemmap_replace_pte()?

No. Please ignore this. I don't like this suggestion.

>=20
> The two hooks have asymmetric locking contracts that differ from
> set_ptes() directly above, which requires the caller to hold the page
> table lock.
>=20
> vmemmap_split_pmd() calls arch_vmemmap_replace_pmd() under both
> mmap_read_lock(&init_mm) and init_mm.page_table_lock, so overrides run
> in atomic context and must not sleep or re-acquire
> init_mm.page_table_lock.
>=20
> vmemmap_remap_pte() and vmemmap_restore_pte() call
> arch_vmemmap_replace_pte() via walk_kernel_page_table_range() with =
only
> mmap_read_lock(&init_mm) held and no page table lock, so concurrent =
HVO
> operations can run it in parallel on sibling PTEs in the same page.
>=20
> Documenting these contracts, and that callers still handle deferred =
TLB
> flushing if an override does not flush implicitly, would help prevent
> sleep-in-atomic bugs, deadlocks, or races in future arch overrides.
>=20
> --=20
> Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/20261208133219.1559914-1-hca@linux.ibm.com?=
part=3D1

