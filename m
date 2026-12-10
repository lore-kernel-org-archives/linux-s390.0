Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879376;
	b=V0V0ck3tRF8TO2TGO/Aq9IdM9i0woXZER2sJn/kPOC1RLM7dtPNs1+7g9PF9QT3AhZ+c
	 jjJBu/rNfz4I9DarS5Ants6jDbde7WiPINp1CPDtQmEp4mRS5A0+i4Cko89+LeGt/U0dy
	 GUAcUKtlSJYTtdoctcRT34Y/2gDiMqviKbc4Gu9DXDEhjbDBUdrFzyAYZtDwsUCRXPwoz
	 u2JaeQRYdtuNekvSxA5bKwqA4Fpcmli6x2pG/4DVrC5V7SzRMZgcWYkHUGfq851FV8koc
	 1phujbbywD5wxgSiSppO4uDpCN5jPkJKnDXg8EyZiTs65i93NkSAtMnUyHUgP1A7MWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=8b/RFqwgTjYXz+u2HO9qNfIKDDFZT8cmf4R2Vt23hTU=;
	b=NQ2nLIVwV0vXQDixURQwSS6wEVElRH4Kv/iQ15N1/l9spRxzn6k42AX7bgfqOFg1jEjA
	 xfOWLOd8V+mAJ7a6z9/yObqAj0vERn7I85PKuNhuyuI3VAENRUA62tN6aungow6GcfyjA
	 25nXwfBonc3t/0gfI2CHBvZ3ZN/oQ+irHlYQlQq5N5MLeU2cnhbZGrfX697vV5U1BFb10
	 sq17rk+5BZpsayUP88DiHtCvciKPwWjMoX1rdc+zpEtEqHaEmBwRD5Sa9bRbK/ISSJViY
	 SN3VA+iqSMnDsAgVM/v64YHUgTV7eszni1xmO62pDkoSmj34StEyoDA6159wnwq53Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=icQXP6xf;
	arc=none smtp.remote-ip=95.215.58.181
Received: from mta1.migadu.com (out-181.mta1.migadu.com [95.215.58.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511B0606A31D
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 05:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=icQXP6xf
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fWX6sz+QJWk/pcFDpCGKiwY1dOHHvZ10g8wsIl5PXto=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796879373; v=1; x=1797484173;
 b=icQXP6xf7/56Z+t2zQu6RiRR/GNW8Cyv15WhTHt3NcRr/apFR9Rc7jpHZVvcnUvkzfmROZs7
 dHxJxJuuBEnso+M+iIpWuQMXbCr2iqiindnQjUo66JkEP7iqz6T7hmhnGc6oMrpLuPoXp/Tc/+w
 57A5Kz3aguEJqO6Hed0pOfSA=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dc439e731878b074;
	Thu, 10 Dec 2026 05:09:32 +0000
X-Mizu-Trace-ID: dc439e731878b074
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/3] mm/hugetlb_vmemmap: page table replacement hooks /
 re-enable HVO on s390
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <deef034e-c3d7-4e61-8c06-61f1d0dae6a4@linux.dev>
Date: Thu, 10 Dec 2026 13:09:15 +0800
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
 "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <2BF29C19-1EA1-4C90-90AD-7861494F29CA@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <0dcbc890-80d7-4bc0-9755-97edb0b5d0f4@linux.dev>
 <0A19EE45-36B9-49B4-9040-70049C7286C5@linux.dev>
 <deef034e-c3d7-4e61-8c06-61f1d0dae6a4@linux.dev>
To: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 12:00, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>=20
>=20
>=20
> On 12/9/26 9:27 PM, Muchun Song wrote:
>>> On Dec 10, 2026, at 09:54, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>>>=20
>>>=20
>>>=20
>>> On 12/8/26 8:32 AM, Heiko Carstens wrote:
>>>> Commit 64e2f60f355e ("s390: Disable =
ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
>>>> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the =
generic
>>>> HVO code performs live valid-to-valid kernel page table entry =
replacements
>>>> using plain stores via pmd_populate_kernel() and set_pte_at().
>>>> On s390, modifying a live valid translation entry directly into =
another
>>>> valid entry via plain stores violates architecture rules and leads =
to
>>>> stale TLB entries, translation errors, and crashes.
>>>> This series introduces overridable architecture hooks for live page =
table
>>>> replacements in the generic HVO code, reuses the existing =
set_memory()
>>>> primitives for s390 kernel page table updates, and re-enables HVO.
>>>> Side note: the second patch is identical (except for context diff) =
to
>>>> [1], since it is also required for other page table updates in =
kernel
>>>> address space.
>>>=20
>>> It seems you might need to do changes according to Muchun's review, =
but
>>> I went ahead and did some testing given the work we did for
>>> 64e2f60f355e.
>>>=20
>>> I tested the following on a small s390 KVM guest:
>>>=20
>>> - MM selftests with HVO disabled
>>> - MM selftests with HVO enabled
>>> - Ran hugetlb-mmap against a single 2 GiB and HVO enabled
>>>=20
>>> The original reproducer for 64e2f60f355e was running the hugetlb
>>> selftests with HVO enabled in a similar guest so that's covered.
>>>=20
>>> All tests passed. I'm getting the WARNINGs below while running =
selftests but
>>> this is also reproducible without your patches so:
>>>=20
>>> Tested-by: Luiz Capitulino (Red Hat) <luiz.capitulino@linux.dev>
>> I guess you only test HVO at runtime, right?
>=20
> You're right.
>=20
>> What if you configure
>> hugetlb_free_vmemmap=3Don hugepagesz=3D2G hugepages=3D1
>> in the cmdline? Did you test this scenario?
>=20
> I hadn't test it. I see the Sashiko review now. So, I tried this now =
and
> voila:

I have a few local commits to convert S390 to use the generic vmemmap =
population
path. This might solve the problem. Would you be willing to help test =
it?

Thanks.

>=20
> [    0.272986] CPU: 0 UID: 0 PID: 1 Comm: swapper/0 Not tainted =
7.4.0-rc6.hvo+ #4 PREEMPT(full)
> [    0.272989] Hardware name: IBM 3931 LA1 400 (KVM/Linux)
> [    0.272991] Krnl PSW : 0704c00180000000 00000308a2fad132 =
(__hugetlb_vmemmap_optimize_folios+0xd2/0x200)
> [    0.272997]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 =
CC:0 PM:0 RI:0 EA:3
> [    0.273000] Krnl GPRS: 0000000000000001 0000000000000000 =
0000000000000000 00000308a3f4e920
> [    0.273002]            c010fff03e9be350 ffffffffffffff00 =
0000030800000040 0000000000000001
> [    0.273004]            0000027e00000002 00000288a2a03c20 =
00000308a42f4b08 c010fff03e9be348
> [    0.273005]            00000000802a9600 00000308a4022270 =
00000308a2fad114 00000288a2a03a78
> [    0.273010] Krnl Code:
> [    0.273014]            00000308a2fad120: e3b04ff8ff71 lay =
%r11,-8(%r4)
> [    0.273016]            00000308a2fad126: ec9400298064 cgrj =
%r9,%r4,8,00000308a2fad178
> [    0.273018]            00000308a2fad12c: ec78ffd2007c cgij =
%r7,0,8,00000308a2fad0d0
> [    0.273020]   PGM+PSW >00000308a2fad132: 9110b02f     tm =
47(%r11),16
> [    0.273022]            00000308a2fad136: a7e4ffcd     brc =
14,00000308a2fad0d0
> [    0.273024]            00000308a2fad13a: 5810a020     l =
%r1,32(%r10)
> [    0.273026]            00000308a2fad13e: e300b0000004 lg =
%r0,0(%r11)
> [    0.273028]            00000308a2fad144: eb56100000df sllk =
%r5,%r6,0(%r1)
> [    0.273029] Call Trace:
> [    0.273030]  [<00000308a2fad132>] =
__hugetlb_vmemmap_optimize_folios+0xd2/0x200
> [    0.273033] ([<00000308a2fad114>] =
__hugetlb_vmemmap_optimize_folios+0xb4/0x200)
> [    0.273036]  [<00000308a404ceea>] =
prep_and_add_bootmem_folios+0x2a/0x190
> [    0.273041]  [<00000308a404dc90>] =
gather_bootmem_prealloc_node+0x2a0/0x2c8
> [    0.273044]  [<00000308a404dcea>] =
gather_bootmem_prealloc_parallel+0x32/0x50
> [    0.273047]  [<00000308a4043da4>] =
padata_do_multithreaded+0xac/0x490
> [    0.273050]  [<00000308a404e904>] =
hugetlb_bootmem_struct_page_init+0xa4/0xc8
> [    0.273053]  [<00000308a40472ca>] page_alloc_init_late+0x22/0x328
> [    0.273055]  [<00000308a4024cbc>] kernel_init_freeable+0x194/0x228
> [    0.273059]  [<00000308a38208b4>] kernel_init+0x34/0x180
> [    0.273063]  [<00000308a2b784f8>] __ret_from_fork+0x48/0x1c0
> [    0.273068]  [<00000308a382dad2>] ret_from_fork+0xa/0x30
> [    0.273070] Last Breaking-Event-Address:
> [    0.273071]  [<00000308a2facc26>] vmemmap_remap_range+0x96/0x110
> [    0.273075] Kernel panic - not syncing: Fatal exception: =
panic_on_oops


