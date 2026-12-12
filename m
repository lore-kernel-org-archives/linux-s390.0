Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037804;
	b=wkFqSeq7m19HtdPn88wwI8wU3ySzTn+pXcV7hP8bQd6qC7b9LfyigrJ3G+PeGpeXXqgY
	 ng+uePJLm2VrrvbTunughcS2HOejFFIbALMQl2rSNoRHOMTWkz5tpNPkJQdlXbVdRSPM+
	 n1s1MTVgEEwNthQHbegVxjBl9YVucySBud53GZwhUyLv9SjK5IdG3CQgYzdJ3TRDhdOES
	 mMbZ8pj0avKXuMp7MzNjvHAutxlCfluCY1xwn6DqKf0KQUgXGi8vqZW0OowpTqXItr/Ut
	 T+ws9fqeykpVwY1sebUPFPeH2M5cwgUKVp/H+9SQhtenXTd0TPTm4wXdCapVJyYbVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037804;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=7dxHhQt3cZty2tC3d7MQJFfgYuuErAJDDHkQ3f5lQFM=;
	b=QcBtkhGo9WtXhF3duPVuxy1hRrRl7W5aEaL0YlxYmnY1ZAqKFOBwsm45mPftWoDzGADE
	 lBYeyHqSAtyqI6kYR6m1MachxDnZDs+L/khAzrAZKq5otM0HhrF9ojXAtM4LT+yRKcCCk
	 zxkf0JEATA2Ktn9JTqlR2nOkdoJj79eAeyBFXcw4/LMTIl3xigt4hmNms8T/fe6uWv9z8
	 crxew/fMEnLCJzf7LBXcXHvJOOaOVUerlofYARr2Rd+pUIzio/ACsD1XH46VUAaEBpMZ6
	 jw5UrGjHnflzBznxVkV+Bo/iyad99I+UwTp+0lh1DUIhS7iatAcVLq+U7vhZ8PuxdQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tr7L3gJq;
	arc=none smtp.remote-ip=95.215.58.49
Received: from mta1.migadu.com (out-49.mta1.migadu.com [95.215.58.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E20606A31D
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 01:10:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Tr7L3gJq
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wvb59d2vzi9NU0+PqBkz3K3JOhULdqikK6iAmYEMI+0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797037801; v=1; x=1797642601;
 b=Tr7L3gJqr39Zt45Rmk60TlV8/nk45GpN9SvW9txdbyc5vI9DTX/iMCNU0TpvpVTiAccYL5Q7
 RLCzb/poaNAiXclVj1vDcaFY2GecsGv+ybugl0bgE6N2+DJnNQ2oOmKBabxRKnj3WqeMIRA9Hr7
 dzcAj8TcY3l7kkwtLnme2W/Y=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 56b0b0435a434f12;
	Sat, 12 Dec 2026 01:10:00 +0000
X-Mizu-Trace-ID: 56b0b0435a434f12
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
In-Reply-To: <20261211193500.17564Bed-hca@linux.ibm.com>
Date: Sat, 12 Dec 2026 09:09:40 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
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
Message-Id: <DEB8C450-19B6-46A3-846D-4B38A9B44C91@linux.dev>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <51dec564-71eb-46c9-991d-f207dca83630@linux.dev>
 <1F395698-F5F1-4194-A4C9-5496C4845A2B@linux.dev>
 <20261211193500.17564Bed-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>,
 "Luiz Capitulino (Red Hat)" <luiz.capitulino@linux.dev>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 12, 2026, at 03:35, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Fri, Dec 11, 2026 at 01:39:32PM +0800, Muchun Song wrote:
>>> On Dec 11, 2026, at 11:58, Luiz Capitulino (Red Hat) =
<luiz.capitulino@linux.dev> wrote:
>>>> Tested with 1M and 2G hugetlb pages, including boot-time cases, =
using
>>>> mm selftests. Everything seems to work as expected.
>>>> /sys/kernel/debug/kernel_page_tables also shows the expected 4k =
vmemmap
>>>> mappings.
>>>=20
>>> I performed similar tests:
>>>=20
>>> - 1M run-time all mm selftests (HVO enabled & disabled)
>>> - 2 GiB boot-time (Muchun's command-line) only ran hugetlb-mmap for =
this
>>=20
>> Thanks for your testing.
>>=20
>>>=20
>>> All passed now, with the exception that I'm getting this new WARNING
>>> even when HVO is disabled. It doesn't happen on mm-new w/o this =
series.
>>=20
>> The warning comes from patch 4 ("s390/vmemmap: Use the generic =
vmemmap
>> population").
>=20
> ...
>=20
>> It is unrelated to HVO, which is why it also shows up with HVO
>> disabled.
>>=20
>> Minimal fix is to restore the check in vmemmap_populate():
>>=20
>> int __meminit vmemmap_populate(unsigned long start, unsigned long =
end, int node,
>>                               struct vmem_altmap *altmap)
>> {
>> +       /* The vmemmap area ends below the absolute lowcore. */
>> +       if (WARN_ON_ONCE(end > __abs_lowcore))
>> +               return -EINVAL;
>> +
>>=20
>> This keeps populate and free in sync and restores the previous
>> behavior (the out-of-range chunk is rejected at memremap time).
>>=20
>> Please note that this will still trigger a warning, now at memremap
>> time instead of memunmap time.
>=20
> I believe this needs to be revisited when I'm back from vacation -
> initially I though this would be just a trivial patch set, but.. :)

Never mind, it's already a pre-existing issue.

The diff below makes request_free_mem_region() and mhp_range_allowed()
avoid or reject ranges above ident_map_size, so vmemmap_populate() and
vmemmap_free() never see an out-of-range range.  It matches other
architectures: riscv defines it as the vmemmap-covered range ("Needed
to limit get_free_mem_region()"), and arm64/loongarch/x86 define it to
their actual direct map limit.

I haven't tested it, but I think this should fix the issue. I don't have
an S390 machine to test on.

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 56da819a79e6..b497d06351b1 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -203,6 +203,12 @@ extern struct vm_layout vm_layout;
 #endif
 #define ident_map_size         vm_layout.identity_size

+/*
+ * The identity mapping and the vmemmap only cover ident_map_size.  =
This is
+ * the maximum physical address for which the kernel can create struct =
pages.
+ */
+#define DIRECT_MAP_PHYSMEM_END (ident_map_size - 1)
+
 static inline unsigned long kaslr_offset(void)
 {
        return __kaslr_offset;

>=20
> Thanks a lot to both of you for helping.
> This is highly appreciated!

