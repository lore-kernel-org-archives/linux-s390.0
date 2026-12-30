Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593945;
	b=hlntbswwUBCsGBkOb0A5O4MFq0PwOxgIQGdXGqxn7f8Te2EV1ct8QFU8iuL6V+7YIvBL
	 vXWBPVSWriSDdpVZ+tRPG+tnfFQITjEQMdtAuUa5B1ZSOTHvRbNry9SJ6JZNsKI73fLyX
	 KKB0XEsd16leGBdmHWE9ag5TL9fuFSH730kKUtlPfthOR5+Ue9TgC26WdEe5RtHQOZFwW
	 I8lMAcMJVrRLUAowqlpgW01Av8Pyl+w9lm+p72Hi/1cCOGMz7Cw+RTOx1RmlPoZQyBxoV
	 fP3v0JYzZB3qx62k9sZcZmac3ytohbc5PDXTxnbNbiikTHHEM7cOANxUy2UsgCPKYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593945;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=y6fFYjFnf5YVXEz0pWBIKOkvaKG/YLNtNeWdxxy59sc=;
	b=ZSFpVM/yjWBbIumtMXNX42sLxdC2caniQCCWsnxjsecfKBKDszeOEXUCmCFkucQ59XuL
	 u0ZByGPp3WLYEJwtd0nqgh4sI7KY1adTKc2LawzDekAxdhsitbJOyBqigzH/2fkZJddBC
	 r9Ao2vR19XOpx6DCXlbl+7Oo+n/G09lElLy9b4aF60zMtmgWf61yhueR8EnUBek0PnX/a
	 P0PydWmyRt+bdrW2qwbq7zxzLQxdnalABBGoyNtpHZ/Efh6Cx11NBKAUUm56mg/RajMW7
	 Mq6zY3xts6ULhnUXx6qpK15yDygGjrQQriw+kq7RAp/zo4z7LF9a/32Ggz7YPR95nZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZEh/8pN7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CCC606A31F;
	Wed, 30 Dec 2026 01:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEh/8pN7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53F3E1F000D9;
	Wed, 30 Dec 2026 01:25:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593944;
	bh=y6fFYjFnf5YVXEz0pWBIKOkvaKG/YLNtNeWdxxy59sc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZEh/8pN7C9kwAuXcrdzNS/Rg4T6VLG7jYO6tCvdSwangUpniiwwcuHTctesHDXEmp
	 E7PDFpQqpscLu5G/LNcI1nLhBMxu1z6l32gnPWD4mFCQJqvFqXJQKQswHj6bjl04dj
	 TBQRBmL0GQapfYxRft6Lpczvm40W5kCVq98KF6OdY2IiWm7Nj3uxYJZRmhnIAUCn+u
	 /VJ5fuGmJjdgwgm8nPxkOnXf4o06/YmhfgrWJDXqsA9BjLkG2gIXEs+Aiu+F6OR9jN
	 v3mFcM9N3S9Ysqif7dohZNaAewZApf9ip+2/irF6EzleTEf/q8BrvyJzbjWQc0XdHK
	 eeyj77FGJ08xQ==
Date: Tue, 29 Dec 2026 17:25:43 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Nagamani PV <nagamani@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 pabeni@redhat.com, wintera@linux.ibm.com, aswin@linux.ibm.com,
 hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com,
 borntraeger@linux.ibm.com, svens@linux.ibm.com, kees@kernel.org,
 linux-s390@vger.kernel.org, netdev@vger.kernel.org, Sashiko
 <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
Subject: Re: [PATCH net] s390/ctcm: Serialize fsm_timer event and argument
 updates
Message-ID: <20261229172543.2c09ee27@kernel.org>
In-Reply-To: <20261221102720.4009317-1-nagamani@linux.ibm.com>
References: <20261221102720.4009317-1-nagamani@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 11:27:20 +0100 Nagamani PV wrote:
> fsm_addtimer() and fsm_modtimer() store expire_event and event_arg with
> plain stores before calling mod_timer(). fsm_expire_timer() reads both
> from timer softirq context, with no lock or barrier shared with the
> writer.
> 
> If a timer is re-armed while it expires on another CPU, the callback can
> read the new expire_event with the old event_arg. It can also read the
> pair of the new arm before that arm has expired, so that the FSM sees
> the event twice.

What does that lead to? A crash? 

> Protect the pair with a spinlock taken by the arming functions and by
> the callback. The callback returns without delivering if the timer is
> pending again: the pair then belongs to the re-armed timer, which
> delivers it on expiry unless it is cancelled first. fsm_event() is
> called after the lock is dropped, so FSM actions can re-arm the timer.
> 
> This relies on fsm_addtimer() no longer calling timer_setup() on an
> already initialized timer; see commit 10c339aff290 ("s390/ctcm: Fix timer
> corruption in fsm_addtimer()").
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/r/178900839135.219967.4379937251971534684@kernel.org
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable+noautosel@kernel.org # no observed failure

Did you add this tag yourself or did your LLM add it?
I'm not sure what this means - not seen in real life or you haven't
triggered the race even artificially?

Please address these questions / improve the commit msg
and address sashiko feedback in a timely manner.
-- 
pw-bot: cr
