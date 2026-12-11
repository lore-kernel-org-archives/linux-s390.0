Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.234
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967591;
	b=A3iMKozlskUt8j1GIYYTwLkD29ppZAYdGeidmmuOtfuZLy0Iei0Z6HTYtZjUp/f/U0Si
	 EUtX9niioWSDtIT8an7uR2Dud3PwlioyBVlqSZTce+STmqsmcZMpebskNRrOB9raSacJF
	 xdB4DMnoR/OYJakHCqFX76mb79Edgw4EaJ/4j22sInUicbCBch64DrdSTCFKffcFGnuhd
	 6ShizuEgOf6dA80+O4eBpGvRWUF0Wzs5FPZABYi+meu9YLBAAERkgMz6az5M8SMYurbzM
	 bdwAWDcr/TgDHpFXff2YApilG4EPKtdSsaR8eZlCpXGytIVvALrvrmNLyfwKsLznmqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967591;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=TbMmXJQvnhEWLwmwKJ7WUsIhrhCbZzATOH1eQK8w32Y=;
	b=SMpNouJS7nxgofAjbmvNKQnOYIVOvwerX0GV2c2qAVnK8YaTghx7gmGXBuoSNymh9d3R
	 sV6ECekoK4opIZSRRGtSRJxZPx5UErLLOTwKdeoH8sJXOWqheEbR7f+W+hVmp6zSnflsp
	 Ws7ZwRai1q4lHp+2CjS0tkYStEywRjU5f+b8v8r1jzGLfSnk35a7NwcrKj5yO6k7pXoJw
	 HAOSf00dsMAQWapYd4tj3dopp95fJWI97S6mpd9qc2cx1frj7Kjgt/s5lSs4kLXIsanKv
	 qeqNgIPloC5m55Pqmw/LZyi9BZxPnRoULh8Cp+n0dU2NPHEtdbkULvWhEdg65vLlNxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xZtgvWp4;
	arc=none smtp.remote-ip=95.215.58.234
Received: from mta1.migadu.com (out-234.mta1.migadu.com [95.215.58.234])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0D2606A31D
	for <linux-s390@vger.kernel.org>; Fri, 11 Dec 2026 05:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A0D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xZtgvWp4
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+P8FxdJEn6ub8HCVfl69jVSylkj9xA1Deo8yxEWFTGs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796967588; v=1; x=1797572388;
 b=xZtgvWp41Ot+zhSKoBoBQEkdW3Bk9qOWhlR4ZW+LyiKODgvoGojEElZarab2AcycQlQILFiX
 ZwJz3JpWVEMSOmyMLgERrQt15vkkDKCTy1NJZab1lOY6131kbvCtJT4J57tk5VgI0Tx9q83bRWy
 5NFnrYy71ZZawJoPdxQLHsoQ=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 905ccdef0d86ba9b;
	Fri, 11 Dec 2026 05:39:48 +0000
X-Mizu-Trace-ID: 905ccdef0d86ba9b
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
Subject: Re: [PATCH v2 0/7] mm/hugetlb_vmemmap: Add page table update hooks
 and re-enable HVO on s390
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
Date: Fri, 11 Dec 2026 13:39:32 +0800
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
 "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Arnd Bergmann <arnd@arndb.de>,
 kasan-dev@googlegroups.com,
 linux-mm@kvack.org,
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
To: "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>=20
>=20
>=20
> On 12/10/26 6:56 AM, Heiko Carstens wrote:
>> Commit 64e2f60f355e ("s390: Disable =
ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP")
>> disabled HugeTLB Vmemmap Optimization (HVO) on s390 because the =
generic
>> HVO code performs live valid-to-valid kernel page table entry =
replacements
>> using plain stores via pmd_populate_kernel() and set_pte_at().
>> On s390, modifying a live valid translation entry directly into =
another
>> valid entry via plain stores violates architecture rules and leads to
>> stale TLB entries, translation errors, and crashes.
>> This series introduces overridable hooks for live page table =
replacements
>> in the generic HVO code, reuses the existing set_memory() primitives =
for
>> s390 kernel page table updates, and re-enables HVO.
>> Patches 1-4 are from Muchun Song [2] (many thanks!). They make the
>> generic early page-table paths honor architecture-specific allocation
>> orders and initialization, and convert s390 to the generic vmemmap
>> population path. They are a prerequisite for HVO on s390.
>> Patch 5 adds the vmemmap_update_pte() and vmemmap_update_pmd() hooks
>> to mm/hugetlb_vmemmap.c, patch 6 adds s390 helpers, and patch 7
>> re-enables HVO.
>> Side note: patch 6 is identical (except for context diff) to [1], =
since
>> it is also required for other page table updates in kernel address
>> space.
>> Tested with 1M and 2G hugetlb pages, including boot-time cases, using
>> mm selftests. Everything seems to work as expected.
>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k =
vmemmap
>> mappings.
>=20
> I performed similar tests:
>=20
> - 1M run-time all mm selftests (HVO enabled & disabled)
> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for =
this

Thanks for your testing.

>=20
> All passed now, with the exception that I'm getting this new WARNING
> even when HVO is disabled. It doesn't happen on mm-new w/o this =
series.

The warning comes from patch 4 ("s390/vmemmap: Use the generic vmemmap
population").

test_hmm gets its device-private range from request_free_mem_region(),
which allocates from the top of the physical address space
(DIRECT_MAP_PHYSMEM_END), i.e. above ident_map_size.  s390's vmemmap
area only covers ident_map_size and ends below __abs_lowcore, so
pfn_to_page() for those device pfns points above __abs_lowcore.

Before patch 4, vmemmap_populate() went through add_pagetable() ->
modify_pagetable() and rejected such a range with
WARN_ON_ONCE(end > __abs_lowcore), making memremap_pages() fail early.
The generic population path has no such check anymore, so populate
succeeds and the same check only fires later in vmemmap_free(), which
then bails out and leaks the vmemmap page tables/backing pages.

It is unrelated to HVO, which is why it also shows up with HVO
disabled.

Minimal fix is to restore the check in vmemmap_populate():

int __meminit vmemmap_populate(unsigned long start, unsigned long end, =
int node,
                               struct vmem_altmap *altmap)
{
+       /* The vmemmap area ends below the absolute lowcore. */
+       if (WARN_ON_ONCE(end > __abs_lowcore))
+               return -EINVAL;
+

This keeps populate and free in sync and restores the previous
behavior (the out-of-range chunk is rejected at memremap time).

Please note that this will still trigger a warning, now at memremap
time instead of memunmap time.

Thanks,
Muchun

>=20
> [   99.799302] WARNING: arch/s390/mm/vmem.c:422 at =
vmemmap_free+0x80/0x90, CPU#1: hmm-tests/25943
> [   99.799311] Modules linked in: test_hmm(E) xfs(E) virtio_blk(E) =
virtio_net(E) net_failover(E) failover(E) prng(E) aes_s390(E) =
dm_mirror(E) dm_region_hash(E)
> dm_log(E) dm_mod(E) paes_s390(E) crypto_engine(E) pkey_cca(E) =
pkey_ep11(E) zcrypt(E) pkey_pckmo(E) pkey(E)
> [   99.799326] Unloaded tainted modules: test_vmalloc(E):1
> [   99.799334] CPU: 1 UID: 0 PID: 25943 Comm: hmm-tests Kdump: loaded =
Tainted: G            E       7.4.0-rc6.hvo+ #2 PREEMPT(full)
> [   99.799337] Tainted: [E]=3DUNSIGNED_MODULE
> [   99.799338] Hardware name: IBM 8561 LT1 400 (KVM/Linux)
> [   99.799340] Krnl PSW : 0704e00180000000 0000025d2d8d6ac4 =
(vmemmap_free+0x84/0x90)
> [   99.799344]            R:0 T:1 IO:1 EX:1 Key:0 M:1 W:0 P:0 AS:3 =
CC:2 PM:0 RI:0 EA:3
> [   99.799347] Krnl GPRS: 00000000fffffe00 000002d57fe00000 =
0000025d2ed52020 0000000083552c00
> [   99.799349]            0000000000000000 00000001fe673660 =
0000000000000000 0000000000200000
> [   99.799351]            000002d57fc00000 000000ffffc00000 =
000002d57fc00000 000002d57fe00000
> [   99.799352]            0000000000000000 00003fffffffffff =
0000025d2d8d6a74 000001dd2deff7a0
> [   99.799358] Krnl Code:
> [   99.799361]            0000025d2d8d6ab8: af000000     mc     0,0
> [   99.799363]            0000025d2d8d6abc: a7f4fff5     brc    =
15,0000025d2d8d6aa6
> [   99.799365]       PGM >0000025d2d8d6ac0: af000000     mc     0,0
> [   99.799367]       PSW >0000025d2d8d6ac4: a7f4fff1     brc    =
15,0000025d2d8d6aa6
> [   99.799368]            0000025d2d8d6ac8: 0707         bcr    0,%r7
> [   99.799370]            0000025d2d8d6aca: 0707         bcr    0,%r7
> [   99.799371]            0000025d2d8d6acc: 0707         bcr    0,%r7
> [   99.799372]            0000025d2d8d6ace: 0707         bcr    0,%r7
> [   99.799373] Call Trace:
> [   99.799375]  [<0000025d2d8d6ac4>] vmemmap_free+0x84/0x90
> [   99.799381]  [<0000025d2dce345c>] section_deactivate+0x2ac/0x2c0
> [   99.799388]  [<0000025d2dca72de>] __remove_pages+0x6e/0xa0
> [   99.799391]  [<0000025d2dd4f5b6>] memunmap_pages+0x246/0x2c0
> [   99.799395]  [<0000025cadd61b76>] =
dmirror_device_remove_chunks+0x146/0x1e0 [test_hmm]
> [   99.799400]  [<0000025cadd6275e>] =
dmirror_fops_unlocked_ioctl+0xfe/0x310 [test_hmm]
> [   99.799402]  [<0000025d2dd7aa3a>] __s390x_sys_ioctl+0xfa/0x130
> [   99.799407]  [<0000025d2e54e312>] __do_syscall+0x1c2/0x4c0
> [   99.799411]  [<0000025d2e55d03a>] system_call+0x72/0x90
> [   99.799414] Last Breaking-Event-Address:
> [   99.799415]  [<0000025d2d8d6a8c>] vmemmap_free+0x4c/0x90


