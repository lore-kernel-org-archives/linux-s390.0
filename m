Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797116152;
	b=KCjYF9EAbIfc2KOcFk5FHXGMyGD+2W1f+bNg26XLXujZmH56P64XO38nJifI6Kw2xYFE
	 3FwBs+yF4geXt+7d1fHfPYCfaEcwboBqidbkmBnwVYCQg6raDdm6Cfpoy1tBGkNh3DlYc
	 52w6irgYUXc/7aehz0d8o4YejdA60lfi12rw1bDYq2rnYfLvK1RnkP+QAWsFrv3IfJRsu
	 CNSiDwNJd1jj69hfL5T1ym10QFykv88FCoCyt2gtFdiL3QVUjQfeF6Ud8hx0shlljI733
	 PYmU5KLDyq+UmXf+yTGi5w4xRPIFjCspUlWUpRiwk95OEySsbdEfD8NQSf0cvJfJPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797116152;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=n79Fg9BAD2PHu0Zt8w3AJl+Sq9ePP+3JUWNArId4jFo=;
	b=nH3OtmllqGkX7twx6CnO/G2bMazHU5uxLLhKwvZT4IujzHpe5wPWhj6W1kzqUre3U65N
	 vP0yv2t1fGLXSzi88olZj8XuacZRWQ10Ie7dRWY9XKfMhyae2aeSwwo5JKK1IJXLElF3J
	 iSG0GFlh6DpU5wC4w8rwYFuMn2tL8DVS74XG4C1rmQDWdGz/icXoVaXu94xNOyQBiiIim
	 mXExxvtBl0CAl0HL/QPXF6R6j128inWyBNqPTZNSCb/wJmLKeUiRawsnbfp0lNWTr14g2
	 gddbcMeLiWnGTUoi1tEl+XPfYgMWK9PKyTdbQX7CFr7z4GBfepwsuBcgEgiqF91N1Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GZnl0vXs;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E21606A338
	for <linux-s390@vger.kernel.org>; Sat, 12 Dec 2026 22:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E21606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=GZnl0vXs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797116148; x=1797375348;
	bh=n79Fg9BAD2PHu0Zt8w3AJl+Sq9ePP+3JUWNArId4jFo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=GZnl0vXsYSqIPJhk/RR/jG3iT2AiJVfIbO0tFj9fXVGXMLW2/1UpwSX8tQOP9LV27
	 BhJifHPdLMVvFr50cpIk2rfEX2rEc8X04Q7wScmL+1FBCwbHX5QjVJUMUICKX0iRBT
	 sPX9V0+LILFjd9KvjHMd4TPPD1G+1TK1f+4pgFwlYFmK/tVfUPToIpPS4Gft6NlW1I
	 ryQfR1cBe2eOIza6hSc4KG+SluKAyvdQoZzWuI/ro52luGsf3I7VpsfDHYJKdwcARe
	 T1BGx7iYNFg93l2Tg5LmxlOyxOF8vpKM3FLrlNoem9NLEoRaZSiwBo7YIkq/wuPaSS
	 tnuuUxtNeWrGg==
Date: Sat, 12 Dec 2026 22:55:42 +0000
To: Hidayath Khan <hidayath@linux.ibm.com>
From: Bryam Vargas <hexlabsecurity@proton.me>
Cc: Paolo Abeni <pabeni@redhat.com>, "David S . Miller" <davem@davemloft.net>, Willem de Bruijn <willemb@google.com>, Alexandra Winter <wintera@linux.ibm.com>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org, Simon Horman <horms@kernel.org>, Thorsten Winkler <twinkler@linux.ibm.com>
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets receive path with the socket lock
Message-ID: <20261212225537.1457731-1-hexlabsecurity@proton.me>
In-Reply-To: <859f6817-c7a5-414c-a394-62829c6666bc@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me> <859f6817-c7a5-414c-a394-62829c6666bc@linux.ibm.com>
Feedback-ID: 199661219:user:proton
X-Pm-Message-ID: 3acc68660702bbd83a6dd0c527b982e356fb2793
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 19:43:34 +0530, Hidayath Khan wrote:
> So 10/10 does fire on
> real hardware, and the retry it gives back works.

That was the part I couldn't get from an emulated adapter, so 10/10
stays. Thanks for the full pass on both setups.

Bryam

