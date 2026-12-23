Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050593;
	b=Jv7DKUcgyWlEXLgUO74NdxPTXGVEn/oqgXmZIKDfPeBiXKVx3lIraygcyfIdWOszQPUs
	 biMssjgtHV5lf6YUEL6o0g6aANARJr89oh9M7MMXvIezzUeS2xg3CBiswnCjLR31WhPnl
	 8HXO4FO28irIyhvKM/odYXFsczxcUYRBwEJqypTmLERtZboMk1iWUL6/rKpyvTPEmSYYv
	 e3Z499xqrV4SbR6tqJtw3SYktaszoyPkmwuuUned+W9UZqb2yHz21StkJp+wIkk0NevmA
	 vwrBmWH4+8VajCaZaf2VwmGmM75lCID8ERm4uSUDrA6tiJsUjjH11yjAOiyFyELDvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050593;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GzuBATAuOWa8isZDbz/4Ie0y++VheYelRSPJwAXKsUw=;
	b=nxP+5gq056k/pGb+vOdn+nIYe7wwC8DEWLsf6os3n20+edBpr0KNDpMYym8sg/uKmCb8
	 rZDAr0FDRDw8JkG/ahK23LSR7vqSXlTiAd+/d8mzhxWc+RR7oejV3v+zu0XLN/sNrPjh2
	 X2fvDm9F91hIRMw4QkB922Q433dZL0aioxW090KdS0ImBcqekwZAURWfdzpvytUlialVm
	 BwPnoyMGkT3pzXu/GS9zPhaVWhy8oAkbZTGJ1D6N+s9xXr5eNkW0qaVUMGD/TDPynSN+I
	 gJpMzqEIv0vrbl0GuCCdqzM/RFR1Dn8JLndbhR4SDLQq8OvdgRjfTuqJ9RV6GVCvyQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv4CjbYB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E99606A31A
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nv4CjbYB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4EB71F000D9;
	Wed, 23 Dec 2026 18:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798050593;
	bh=GzuBATAuOWa8isZDbz/4Ie0y++VheYelRSPJwAXKsUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Nv4CjbYBLshCjJL7RNwlNjrHbkk8/CVwI2iABZ7yK+HziwMeNUO63WYgc3E2dnHcR
	 G3BF5dGm13DdxD+bmfa+pLUcn+Ig7OAz2jOD3HxBHy1JaDn4wpsR174TX5z/8TTJ4y
	 fIrCSlWAEgusdYKu5thZvR463I1Gp+WE8HgfH/ouXbj45aQ4cc29NdHqoFX1NP5Yqg
	 ceR5PZhUjUqDPgdHZwIX8WG1FjRcN+dEjtK7DrtBmDmuKsK/AAqxLBq8xZw/OV+9NB
	 Zv0Lih3b5khOgZ+BQjaYMHkbE6J8DsuzQfOtwKEepmlT61d3SbGhQ0OYE1Usx+2wOG
	 R8awxzvPGX+pA==
Message-ID: <sashiko-outbox-286538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] s390 PCI error recovery fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Farhan Ali" <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261223181520.839-1-alifm@linux.ibm.com>
References: <20261223181520.839-1-alifm@linux.ibm.com>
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
Date: Wed, 23 Dec 2026 18:29:52 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 2, and 4: no issues found.
- Patch 3 ("s390/pci: Use READ_ONCE/WRITE_ONCE for function hand..."): 2
  potential issues (1 High, 1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223181520.839-=
1-alifm@linux.ibm.com
