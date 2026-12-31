Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686853;
	b=DK0xVX7CTU9K7HcYRVMDf3J5GcwaVT/NngJVQZAzlKSQa5JNmtB+sL1ZhNQC7ymkIfLw
	 hFhMjn4eGZe2jf2IB7BHyoDTrvxtPbcYAHM24stStVGqUrcjEgsF4mdp581d1nEPerxiB
	 yRP1qkd8aKA2t8Dh5OPfA7jvD5vbn4MPwFbUqMncBBPlQTyORa9o+SrB+1KsuUYXMxd2l
	 wXacaBxaQqeeBdJzliaaTyP4xztUc+FN/mgCYsVqjHZDNjatZv8MbcZ2EfdsFxfvKlsA+
	 3GPSdHAlWVt+ez+mNGbpl1agx0tUT9SRWQoM+Udmmuv9WtK5zklbx62IptQnl0cxJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CzdyzS3bqthdIATAt9jY+f2McUlTdV3uaVG1K0x9AaY=;
	b=hP9IgcPvu7cendngTv/UW6AazZee1Mb0PX6UMhclqXidSVOGoEsWWGUKXl8c35B8lL2m
	 e5JaHiWYEhey++xilehHlomAQyBXO4n2oWHV7ophWwoEpAooOyT1wuct7D86lXPaIgOHZ
	 peg/GNITMnJubQ1hYwn3wgr5fwscjsxrBsdQB4vUlTaNGuXO7tp2QE4BnAsJ9Zx2VVKox
	 bHLPU3L9apFYIF3hOYBmazzjw7dXCKOkGvb3s0wnlJ6R8xOwkz+V/aiBHqJQIwKIoZzcI
	 dpMuSVXjoZN/wWUBAt1Bgix90wPSNjueHh/DEQRs86NgDJJEqKqkpvNI4lj9WY/4TPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf8tDZP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C30B606A31F
	for <linux-s390@vger.kernel.org>; Thu, 31 Dec 2026 03:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qf8tDZP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151AE1F000DA;
	Thu, 31 Dec 2026 03:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798686852;
	bh=CzdyzS3bqthdIATAt9jY+f2McUlTdV3uaVG1K0x9AaY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Qf8tDZP01FeS3wgJ1qvZi8GaK4jM3qUT2A/aTVWVNubVnhRwx5yztAt0jBTnRYlJZ
	 mvfTk7F3HA35e+7GWdzFbYNe891/YWjqYyA66J3tyoOUnziuukpbYXXluQIktd0+Um
	 JLhzmbum3DmF5GHK6Qzf9QYphXrav/0345pxTb5VNlNVDRISaY58oLYAe4FhSVbzxq
	 u9D5HHU00MZa3gXWCo3C1iOFA6inAiSto3c/Z+eYT8P/3oTlrahSI2jZ/PRo4056vz
	 IEYxAU6udZtl4vnFJoMzX07RbCXXJmXhZjDdgrXiG5pwFVEglM51xb4T2dzme/HCXg
	 h4W/xdmzoH0oQ==
Message-ID: <sashiko-outbox-293519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/sparse-vmemmap: reject unexpected PMD mappings for
 HVO sections
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Heiko Carstens" <hca@linux.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "David Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Lance
 Yang" <lance.yang@linux.dev>, "Qi Zheng" <qi.zheng@linux.dev>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>, "Sven Schnelle" <svens@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, linux-mm@kvack.org, linux-s390@vger.kernel.org
In-Reply-To: <20261231022320.2555944-1-songmuchun@bytedance.com>
References: <20261210115613.2684136-1-hca@linux.ibm.com>
 <20261231022320.2555944-1-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 03:14:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: missing Fixes trailer for commit 65044d30c44f
--

commit ff8109d47bd8c326899d9403e8407ec375ad8679
Author: Muchun Song <muchun.song@linux.dev>

> mm/sparse-vmemmap: reject unexpected PMD mappings for HVO sections
>
> An optimizable section can span more than one PMD even when each of
> its compound pages occupies less than a PMD of vmemmap. Finding an
> existing PMD after installing shared PTEs can clear the section's
> optimization state with read-only mappings still in place. Later
> struct page initialization may then write through those mappings.
>
> Reject an existing PMD when the section or compound-page vmemmap
> covers a full PMD. A neighboring section cannot account for that
> mapping.
>
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>

[Severity: Low]
This fixes the incomplete existing-PMD check in vmemmap_populate_hugepages()
introduced when commit 65044d30c44f ("mm/sparse-vmemmap: support PMD mappin=
gs
spanning sections") replaced the section_vmemmap_optimizable() check with o=
ne
that only tested nr_pages.  Should this include:

  Fixes: 65044d30c44f ("mm/sparse-vmemmap: support PMD mappings spanning se=
ctions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231022320.2555=
944-1-songmuchun@bytedance.com?part=3D1
