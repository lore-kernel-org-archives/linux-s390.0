Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302324;
	b=K2mhScPteMrvfr905iqrHvECeSoYSrTVWYHU+wN/YZ0GIejDYLvDy3mBprorZpCJvmp2
	 OrPOvdW2IlIgQrPbMSoD/hAIwvzKWw+gAfV/FcGmLBoD60KHJZQy5fhcyshqkCKir3Df3
	 eXoa3FWpsF62FuqYlbZdapjsI4Ffg34T0DgFW6E0qLU4DP+xevDpGf353RAwBo4xd/8UP
	 6w8wnkAeuHt1gTo7rdzSuTFoWIThC40iHdlKd5SYxGF0l5Gw2RztXA9YG9ei2E75kuyOR
	 Db59SsQY1AkiDhIV+l35Dw+6JUvv7zKNnvRo4iVBQz9Pyp/dNViWO8FoHEtdXLyofMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302324;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bm61PD4iJyvX54hj5nK5JkjNFyMMPf2NUlN/sjowU1I=;
	b=Xkc1HZC+5Cu3qGUw0ukKdBHpPV1Bl79I1/v9m4tzZJAjzbR6bD8mtZwBSAJMjR/PKNer
	 gEqYDLVD9aCjdDRGV097R7ZOdvbEd/mlBQKhlXDBANW2cGcuBZoEnRHRrioCrwCxS0+4s
	 1dqZ9jE/PHRafhhiMDswR21chAgQm72R8vxTHqWGR5TzbcVjdtP6q7jeZmPt8JN6z4ETR
	 y2O154mPCp/jYh13i1shwnHTmDmWvFHae/AjqExYOt6ZFo2VvleQ8nTSg63ED9tpAlS8O
	 ijQLMBNz+4kMlofvq4tEWtEcgAxNEZul5eF9GSDyOcxVtRmXt55vK3sWbvQ7mAklp5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maoLP2kY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9C2606A31D
	for <linux-s390@vger.kernel.org>; Tue, 15 Dec 2026 02:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maoLP2kY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95C921F01564;
	Tue, 15 Dec 2026 02:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797302323;
	bh=bm61PD4iJyvX54hj5nK5JkjNFyMMPf2NUlN/sjowU1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=maoLP2kYPrHe2jQqKvDMiPO280hOcCuEURN1m9jIJw3j9STiQm8RLaEca6l3KT0CK
	 cE/PMi6bllkAsXha3bLzKvb1PSNvInY7+olRQiVGeOCjHlfasNcBrlTmxJj4r+2r9x
	 X3FaK4x1b8daH3ZYoxRqZwK3Y/TgKORToVAc2G4PUsi2ksFIC2to3faZVQng9G1LQO
	 lb1Tosau90kCgoSr1/H/kwNEB4mxHtfW8xUOtRUK4kYgBC0ksTB4RwxBxpceHJqbXI
	 GC3jYnxrFm5de4IQ3GHSizBWx7WvaRicQCdxGW5bE1+B/0jly2kCGIJ1Qlcv4QeiGC
	 z1Im4ix3yDY9w==
Message-ID: <sashiko-outbox-269838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] Harden preferred CPU management against hotplug
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yury Norov" <ynorov@nvidia.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261215022449.1757605-1-ynorov@nvidia.com>
References: <20261215022449.1757605-1-ynorov@nvidia.com>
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
Date: Tue, 15 Dec 2026 02:38:42 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 3-6: no issues found.
- Patch 1 ("cpumask: add reset_preferred_cpumask() helper"): 1 potential
  issue (1 Low)
- Patch 2 ("sched: restore preferred CPUs when hotplug removes t..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215022449.1757=
605-1-ynorov@nvidia.com
