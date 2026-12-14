Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234648;
	b=oOmAJv8oNw4bqKd7FwdGUG2YjwkBSfDYaP/TwhU3GMqYeTfnY/8/Ysd6R3cvQXuOOaP7
	 rP5kCQgvypuo4d+8Lsqds9yfz04XZy958BF48FLrXLiDkFl2Dsl1y9rD5wY80FEFOM3u1
	 pFh9m52QFfvHH8PxeQsWr/ZvcxqIEBNQHBHapCeH2pqfUOrrQPCKG2brkrJ1vR4nVLSVm
	 rr50e3fm3N//3hIZqdLnOMpyOFWHMAxKq4NxTRgwcKoi7P2JkCOwUGw4XBqZ9byPZcY+e
	 U8ibESxNrGzPSBJS2UBKcp3i0JLrwAdUCTSCVpd5DBg65XZA1zu/jBmOeiQrkD4Q6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234648;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:
	 X-Spam-Flag:X-Spam-Level;
	bh=kVJkqnER7uXzj21WO19IugLKn76qsDe8R24Xqap7sQ8=;
	b=buCGQAinh5nOodH8dqgACKE4KBoDgg5T40GpeK1Z/vDmuoy6gljtN74FHegDdK5Gzd3J
	 FEH3pLlQ88c2BrZB89CMeayYXIY7VTHy0+KJWReuf6Hx8KcFX90/8J+i8dYeXiEkbemzD
	 jFKLkCRGr0x7y3WzQ51jKoacNu19RSuhXIiyOVFM8p3qNmpvGvZ6S/G2TuqFfEuHZ15Nq
	 8RaKcu6GjgvCabuPF0YSyKGFQ7LBB8Ukt4Cfnhm3By5MqgBK+185KcCQ3l1X1zGY214Cp
	 rxJIEoyDURgvIp5R4dQXnto6Kc0Qh+k86xJQseyYn9C8j+fYSi4YvkOkuQJ+e2cgelg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qWKcm6Dj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6IsKFkj9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qWKcm6Dj;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6IsKFkj9;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31D0606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 07:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31D0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qWKcm6Dj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6IsKFkj9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qWKcm6Dj;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6IsKFkj9
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BA6D21FB5D;
	Mon, 14 Dec 2026 07:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797234645; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kVJkqnER7uXzj21WO19IugLKn76qsDe8R24Xqap7sQ8=;
	b=qWKcm6DjZCyzIrOHYnpKuaLJH8F+5MXM11u5+PVBiFI8uezkZdWRMDgy1Jfq6OxmpS25ee
	Kb/HTutPlV0odOy81PQgd30ukc26Gm0ezjRVwWHwkmjjAUZOoArEYmWc8ndJ4C7Luyv8gF
	wRXBv/iB57FpnK8ucxTxpRdcRqC75vI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797234645;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kVJkqnER7uXzj21WO19IugLKn76qsDe8R24Xqap7sQ8=;
	b=6IsKFkj9pb8/w+T+MIzB2T7PzqBs2mzoNN42lLoh16+DLGi0jb87fU4JcL1sOj4ILGLUo/
	0t9uCumG6rf0U0Dw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797234645; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kVJkqnER7uXzj21WO19IugLKn76qsDe8R24Xqap7sQ8=;
	b=qWKcm6DjZCyzIrOHYnpKuaLJH8F+5MXM11u5+PVBiFI8uezkZdWRMDgy1Jfq6OxmpS25ee
	Kb/HTutPlV0odOy81PQgd30ukc26Gm0ezjRVwWHwkmjjAUZOoArEYmWc8ndJ4C7Luyv8gF
	wRXBv/iB57FpnK8ucxTxpRdcRqC75vI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797234645;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kVJkqnER7uXzj21WO19IugLKn76qsDe8R24Xqap7sQ8=;
	b=6IsKFkj9pb8/w+T+MIzB2T7PzqBs2mzoNN42lLoh16+DLGi0jb87fU4JcL1sOj4ILGLUo/
	0t9uCumG6rf0U0Dw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 7868F1344F;
	Mon, 14 Dec 2026 07:50:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KFyeENWfH2uNdAAAD6G6ig
	(envelope-from <hare@suse.de>); Mon, 14 Dec 2026 07:50:45 +0000
Message-ID: <e2737310-7622-4c74-b1e7-cca1b981a0ea@suse.de>
Date: Mon, 14 Dec 2026 08:50:44 +0100
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Proposal / Discussion: Integrating mdraid-kmec features
 (declustered RAID, N-parity, checksums, performance, write hole, snapshots)
 into mainline md
To: Anton Gavriliuk <antosha20xx@gmail.com>, linux-raid@vger.kernel.org,
 Hiroshi Nishida <nishidafmly@gmail.com>, artem.blagodarenko@gmail.com,
 Miroslav Cimerman <mc@raidlab.org>
References: <CAAiJnjqJ3eLksMwfqJ2Dc9KsATVfbaO7WWKuvBWJ23sqBG7QFg@mail.gmail.com>
Content-Language: en-US
From: Hannes Reinecke <hare@suse.de>
In-Reply-To: <CAAiJnjqJ3eLksMwfqJ2Dc9KsATVfbaO7WWKuvBWJ23sqBG7QFg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-11.79 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	XM_UA_NO_VERSION(0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com,vger.kernel.org,raidlab.org];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email]
X-Spam-Score: -11.79
X-Spam-Flag: NO
X-Spam-Level: 

On 12/11/26 9:09 AM, Anton Gavriliuk wrote:
> Hello
> 
> I have been debating whether to send this message for a few days, and
> finally decided to reach out.
> 

[ .. ]

> I am not a kernel developer, so I cannot write the patches myself.
> All I can do, ask all of you and assist in any tests on the real
> modern hardware (AMD Zen 5, PCIe 5.0 NVMe SSDs).
> 
Hmm. The normal way of doing things is that one of the developers of
those patches start putting his/her name on the line and post the 
patches upstream. MD nowadays has a quite active maintainership,
who would be more than happy to look into updates to the MD code.
But I don't think that anyone not involved with the md-super effort
would step in here.
So please reach out to the authors and ask them to send their
patches upstream.

Cheers,

Hannes
-- 
Dr. Hannes Reinecke                  Kernel Storage Architect
hare@suse.de                                +49 911 74053 688
SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
