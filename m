Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888858;
	b=UNq/5xEBW89lDdFBp53bOWVQ6NYKBcnjFEi6L0CAcM6s1FHbYOalsNmUS4bbO7EniDrt
	 OlBq7FnMxRyARZEcce6LGHIKsJ/lNjj3mJprFXe5XQzIxpMCqwq4dTR1uB4KhdRKvaq/Y
	 /jwKOXPo+Hsl1qmRajENeqMMDoB6So/51Eo37WClFmiyVw9IbyV6eSLWMpOjFEwiCG5RP
	 wFNf/XJf7pMrxaPB1XN90qIag6R7/1AymsDCh1Y0s3gWhwYJcjgneJqn/w+ArilPIJWgK
	 GjLS2GXpENnxR+1TI1aS4D1mD0p0+4EC8U0qe2ERrRY6ohuIzEFMXlSo/72dwsd/GLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888858;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=o+45KVjGYiQbJC+xckun7k1hJvVOKbSU1ieSGg1rRgs=;
	b=MNZCMKAoMpAu7kLYHhrdA3pKBKn7eY+c+J5BeCJqB9GcPTeCE/wDlN76zzC/KToryXt1
	 9VPMJFwwScLuDL9J5YnHk9W+opLjngeh7C/Pn9LKOJ3Pcr4lCcK/OwcPthBJwmLra8l6g
	 CV+2RzZqfl0v+s4AXOBuhSkSWBrhCBuzdN05SDmCgKZUP7TFgRH/PqNz/X43Ps54VnlKV
	 hp73HBHyMto7iAzUYJ4HPtXrvyGbORmsKqf3SV6KdSHBxYU7syZQcMAiFEfoIc9iH/wU1
	 U/PnCGZ/jGWGO+/++bkQaioMLnbTTj6feoVRMn0yxPj1f8z/tratoiWKqL1Tl0Kfw/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbJZJuqV;
	arc=none smtp.remote-ip=91.218.175.40
Received: from mta0.migadu.com (out-40.mta0.migadu.com [91.218.175.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F0D606A325
	for <linux-s390@vger.kernel.org>; Thu, 10 Dec 2026 07:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F0D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YbJZJuqV
X-Envelope-To: linux-s390@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h70q/nkKVldd16I+owgYV8RgnG1QfiuR4E1BmGzvVuc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796888855; v=1; x=1797493655;
 b=YbJZJuqVEyLA1PEw2eQwEeC0dtILN6f+7TGz5W0UDwy7KyEFFU+LZqOtvJz4sTJ1ZQo/7aMA
 Dkm4N2StzhKIsqP7JhqBQIHNsQ2Vhx13I0Aw9yppFKR40cA+El5W2nbyGhmEOxafEWYMtdDQe0c
 Vj/mIWruhnFQXept1/MajrhY=
X-Envelope-To: linux-s390@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 18548cb6874a091a;
	Thu, 10 Dec 2026 07:47:35 +0000
X-Mizu-Trace-ID: 18548cb6874a091a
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
Subject: Re: [PATCH 0/4] s390/vmemmap: Use the generic vmemmap population
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261210074221.8558A66-hca@linux.ibm.com>
Date: Thu, 10 Dec 2026 15:47:15 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Muchun Song <songmuchun@bytedance.com>,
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
 linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <B09E8492-158C-4252-B3C0-6AD079E272C8@linux.dev>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
 <20261210074221.8558A66-hca@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 10, 2026, at 15:42, Heiko Carstens <hca@linux.ibm.com> wrote:
>=20
> On Thu, Dec 10, 2026 at 01:54:05PM +0800, Muchun Song wrote:
>> Hi,
>>=20
>> Patches 1-3 make the generic early page-table paths honor
>> architecture-specific allocation orders and initialization. Patch 4
>> then converts s390 to the generic vmemmap population path.
>>=20
>> This series is based on mm/mm-new at 74c1390e0574, which includes its
>> prerequisite, "mm: Generalize HVO vmemmap population" [1].
>>=20
>> Heiko's HVO series needs to be rebased onto this series before =
testing.
>> Luiz, could you then retest the boot-time case with:
>>=20
>> 	hugetlb_free_vmemmap=3Don hugepagesz=3D2G hugepages=3D1
>>=20
>> [1] =
https://lore.kernel.org/all/20261205032627.4745-1-songmuchun@bytedance.com=
/
>=20
> I'll send the rebased series later, and test that as well, of course.

Please fold this series into yours, thanks.

>=20
> Thanks for providing this series!

