Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274084;
	b=CS8eUVxE6P8lNEz7k234D7qUPM6oOlq7gxT08zJ4GoQeQceaNgt5o5OqVBLiHc01s/u2
	 XCWIU8FZM8mtkWe4MQ8nQFZ/SlhagmcWeZxZmHtqIJxkSbzc9mIuTSJcuBc5rI1gTi0Fe
	 Wl67hfoZfeRrluA1DkY86MKjbiTGzIdmPMPSWHWkxT0+Xml8U2x6LuBwIn6zg30SBfHbL
	 h3f6+n0dCU5xheIZvb+nMJSV6rHyXjUsy5qgG8UKk9k8cZymSkJAetB2csH2emsw5baVE
	 GTHffv3LdsgeHbq+/iz1kHePg16GPolZBdaHLm40YvxgrWr6keaLcCDiFCCxN2mbmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274084;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=blrGWsvBax2S417SzEUcqGCtTwTVTjnVFuW6UXb07JI=;
	b=TbZBM0H2TYKhNJlbRnP1GxUAeSjuRSAMe8TsR0tA8WJEN75dpwT7z2untEI9+XccWMWX
	 Z+NxHac/sECcKYsx75I+DIq86v+GUzSqzObEPOARj44+Ode7D43yLe+6kDjR/ys53/fVW
	 V+8sITDiD/ks7w+6ACDJWG3bTBgvBb2cShZdhnPonsfliL4v2CTEjNeLkAXmAr6+JNanw
	 LD7UKrlOQcQOBjsmeOdoqkWa997Uv9c7erLQmeOUBTf5SWzRM+fsEirpKgHbu14xBC+Yt
	 nAw7i9qOKV+4OIjHBIef2guyCB8GpRDzMK4qnEwPlKv+YOrbf3kBBTs1HBNnx+Rel6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBxeuD1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C49F606A327
	for <linux-s390@vger.kernel.org>; Mon, 14 Dec 2026 18:48:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBxeuD1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD30C1F01567;
	Mon, 14 Dec 2026 18:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274083;
	bh=blrGWsvBax2S417SzEUcqGCtTwTVTjnVFuW6UXb07JI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PBxeuD1MZjw20gf/fkM5vn9xN7hPH4oeqU8+BC7suwqD2PvGY58kzFLaDCZHgbaEF
	 cec2HATwjWXL3ylL+MzsC9rHDjCTZdu/PP5FsHTfwp31raOcVUV+8u+VlSWXRIcMz0
	 VWOFeTJGsHaaIhe1I7D/VkIFzvEQn052EeBihpo52x0B/zdbKAkcMG2ok1K6Qa8HJs
	 VMGHGQYHEwK8qY9kRiiZXEl1vvOoZFiIurZYrlhArE0kUM5GWqNggBeWumnaFobZ3x
	 FlAoeoE2vv065YCqi6hPqwju7qMTBdgwJQMlW5ROGe6GVNB5kr74d9rb6UtmKtfZP7
	 g2oM1BLWHb7XA==
Message-ID: <sashiko-outbox-269293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mm/vmalloc: Acquire init_mm read lock in
 vread_iter()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Heiko Carstens" <hca@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214183458.976462-1-hca@linux.ibm.com>
References: <20261214183458.976462-1-hca@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 18:48:03 +0000

> Reading /proc/kcore calls vread_iter(), which walks kernel page tables
> via vmalloc_to_page() -> __vmalloc_to_page() without holding any lock.
>=20
> Concurrent page table modifications, e.g. via set_memory(), can lead to
> use-after-free races when page tables are collapsed / freed.
>=20
> This was reported by Sashiko [1] on a patch series which enables large
> vmalloc mappings for s390:
>=20
> "
> __set_memory() holds only init_mm.mmap_lock, while /proc/kcore reads
> live vmalloc and module areas through read_kcore_iter() -> vread_iter()
> -> aligned_vread_iter() -> vmalloc_to_page() without taking
> init_mm.mmap_lock.  Live initialized areas such as BPF program packs
> (alloc_new_pack()) call set_memory_rox() while visible to vread_iter().
> [ ... ]
>=20
> [1] https://lore.kernel.org/all/sashiko-outbox-252751@kernel.org/
>=20
> Fixes: 41d88484c71c ("x86/mm/pat: restore large ROX pages after fragmenta=
tion")
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214183458.9764=
62-1-hca@linux.ibm.com?part=3D1
