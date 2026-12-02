Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796239253;
	b=ilVnwK/hoo/iH2bnyQ/LpyYtAot3nf6FDY3GTms+xI9MYUHqpRyvbqlJ1NB+pRxvpbQ+
	 169m8aEWSMFdfcbTFBP61Up2pRRfY8bc+8XuqEEnb56mgq2zBjHn3I5W6B2QWNyROX/zC
	 /ZZhtplG+lEAc/nHkrlUN04S1HQY0Egk4Lba+5AOpfIeOwjQPrsTXyVXJzjC61Q2jBcJG
	 OkjFy6XCFb+AXU6j6542UEzLkwW0muhNSr6TFOvc92V8b5g27cpmn2geDGOeuHVMljRag
	 ECrp3dARKQHhmyzUHxsm4luDdnSS3LdQnNXJ5LG9/KH+sYg4S52XpLK9mLmp7sy2llw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239253;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UWjPUaq8KamLGTpXFlxBiW45OTMe+yOTNTNchPLUBXM=;
	b=bpJiZBZM/3jMKCfDQMhjbfxTE+RdJlRSSjvD8qVub0vQ6SU6+qmkQtygo9eCsswI8Hn6
	 hIQmGy4xkSSI89jlchhQoDjJd6J3z/A1S6dg5mnt/lXEZ+SRIuDTV3DnKT6sCEWiPEiWM
	 IYssz6nnTQXIi43Rrhj9cKk/j7eUCTPircxDZN+Oe6SQraMv+P8fO7TahAwvfLlWByFJf
	 kG9KeNjx7U58/bPT6NhFk0Eo98dwivIFFNIgC/vy2zkLeiWGdB1vkLahhaMcozKegJo1/
	 rnrgX0KZntbhTMrNr90tASJvSQh58l41PpdygzkPSzBMgjIq9yOwG0wxVEGmqrDfE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvJcLIN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7522606A322
	for <linux-s390@vger.kernel.org>; Wed,  2 Dec 2026 19:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvJcLIN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B2571F000C1;
	Wed,  2 Dec 2026 19:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796239253;
	bh=UWjPUaq8KamLGTpXFlxBiW45OTMe+yOTNTNchPLUBXM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvJcLIN+in8IGA2mIG9yl14qbwezkNTayGcwFQqUonE0G22YP1EqP+02ifbYuPrmq
	 bb9wlvzVMEu4YOGy3rd83muF4wkW1zanLFiXcRYq8oTOn918/NiN0mhSyxH6llcDXb
	 l1nyJjx1eQjYu9gUzy/fFc3sUNEDJ8XYFWs9TiNPpWdy/uuFae3bBRFCfSQ1LPtHyY
	 zG04T+t36fm8WrC9Z9x8T8z2+AC8Pl5wXHzeUT+YiboMvlpBNoIOg5hH50vd19ACmV
	 4vDJX1fk7x6Yota6UJEIHHIhMmZSGqtGME//XGG0OgWqyyZcoIULzpqLmr3NZ1CFr1
	 Ge3nia0umZHCA==
Message-ID: <sashiko-outbox-246549@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/12] KVM: s390: More fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Claudio Imbrenda" <imbrenda@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261202185020.241132-1-imbrenda@linux.ibm.com>
References: <20261202185020.241132-1-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 19:20:52 +0000
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 12-patch series:

- Patches 1-7 and 9-12: no issues found.
- Patch 8 ("KVM: s390: Fix *_test_and_clear_softdirty() functions"): 1
  potential issue (1 High)

A detailed review has been sent as a separate reply to patch 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202185020.2411=
32-1-imbrenda@linux.ibm.com
