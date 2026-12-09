Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813309;
	b=qoY6ipcQn+IU1MCXB+ktT/n8Otnbcp5rDuYAB8JSEQEPY1DgRlL/hNRbc8rzhUjd5G/o
	 PTnrROTwlml5aQMT9swx3UkDiKmif69iz6qxxB7CyGe7qO/DTnMH3CSgMFki9FPPTxXKG
	 S+D2Urm5xxz+Y2HsM+vqj1IjjTxs/MOV8mduopTxhpv1JklvRwlpTnNtAtrKq7IxksdEm
	 BOvFhd6gnSZlibQI2oYAbKPIMcAD3JOQkyApsog0pwOQ4fu+5F3vaISvcylreNNYprWIa
	 c/Ogp6WxlI/Pvoy4GScNN/yEcyQ44ek2GKNdAXeYOxl33aov1hZxjtjKfFdurficKVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813309;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KQF1JJ5oLJJprZPMNcnY2T7GiTDD1bltu1a8EE3Wr7k=;
	b=z7MECaARGhuXzIFH9x5wKF4P2A64u+1B/ILjcMP1Ou5sHr34jAdb70aEmG2TXv6Rzr2Q
	 HZTlOoHE6YPUtN6uI6ICsw8ZHhh/rkfrJdx0u4uE77tp7Cmb8hGoLQlNkbK3k9uZq5to3
	 9Tvo3xeFhSr8mCrhGjKf12rjHWpsP469H/dNsEgMfJPQilKokaY3b9u5/UNnjTQ+G6f9X
	 FSXo/khbrc0oA7UV8bPCcK1RKXbZVLsTWYcQyBIrUBOHux2gQ374WzR5MDjW25dBK6U+X
	 xtUPD0preBmPbqECeSGR1FeCAtAg2wTA89v1eYmk7Q5BWKcCICsBSwTzNfujbei9zdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="es/7L9eb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685AE606A31D
	for <linux-s390@vger.kernel.org>; Wed,  9 Dec 2026 10:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=es/7L9eb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E3D1F00A04;
	Wed,  9 Dec 2026 10:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796813309;
	bh=KQF1JJ5oLJJprZPMNcnY2T7GiTDD1bltu1a8EE3Wr7k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=es/7L9ebsR4WwYuhJys0Bv7W8OfbmNtNoUbw7P/dIODYsJeSBtrpV9NByPrHwByYL
	 UcaNKCARL/vqp8kZu939RPUdG6zAgvJWhdVUwI+CRTfRjJd8jZpH4ocpsv0TW+/hKk
	 /LQ3wcWileJrhHZicou6dLcPrEtLqDc2ebeCjjiWav6d99vdJv67S77a2iA1Jib6Ja
	 Fcu1ePibJJkU/+9BrPxE0yJpGoCv6ss5i8BimO+T3XBuKt2ncul+5uEHaX1hs9x6Rm
	 qGfQLxp9Yb1sO0z4scPuUI7aavQVcO3eQM7gAynpj9x6RD6vfrWeTCzD98EHgY/uth
	 nrLcTXqhTqu0w==
Message-ID: <sashiko-outbox-258548@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] s390: Few kprobes fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sven Schnelle" <svens@linux.ibm.com>
Cc: linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209103833.3954749-1-svens@linux.ibm.com>
References: <20261209103833.3954749-1-svens@linux.ibm.com>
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
Date: Wed, 09 Dec 2026 10:48:28 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209103833.3954=
749-1-svens@linux.ibm.com
